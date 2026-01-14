# Client-Only Application Backend Integration Guide

## 1. Introduction

This guide outlines how the client-only application (e.g., mobile app, flutter android) should interact with the backend API and WebSocket services. The primary goal is to enable clients to authenticate, create and track orders, and monitor driver locations in real-time.

## 2. Authentication with Firebase

Firebase Authentication will be used to manage client identities. Each client will have a unique Firebase UID, which serves as their `client_id`.

### 2.1. Authentication Flow:

1.  **Client-Side Firebase SDK**: The client application should integrate the Firebase Authentication SDK (for flutter android).
2.  **Sign-Up/Sign-In**: Clients will sign up or sign in using Firebase supported methods (e.g., Google, Apple, phone number).
3.  **Firebase ID Token**: Upon successful authentication, Firebase provides an ID Token to the client.
4.  **Backend Verification**: This ID Token must be sent by the client in the `Authorization` header (as a Bearer token) with every API request to secured backend endpoints.
    *   Example Header: `Authorization: Bearer <FIREBASE_ID_TOKEN>`
5.  **Backend User Creation/Lookup**:
    *   The backend API (likely via `app/api/auth_routes.py` and `app/auth/firebase_auth.py`) will verify the ID Token.
    *   If the token is valid, the backend will extract the Firebase UID.
    *   The backend will then either retrieve the existing user associated with this UID or create a new user record in the application's database (e.g., in `user_models.py`) if it's their first interaction.

### 2.2. User Registration and Profile Setup:

*   **Registration Endpoint**: `POST /api/auth/register`
    *   Request Body: `{"firebase_uid": "string", "user_type": "client"}`
    *   This creates a user record in the backend database.
*   **Client Profile Creation**: `POST /api/auth/client-profile`
    *   Request Body: `{"home_address": "string"}`
    *   This creates the client-specific profile after registration.
*   **Get User Info**: `GET /api/auth/me`
    *   Returns current user information including client profile.

### 2.3. Securing API Requests:

*   All client-specific API endpoints (e.g., creating orders, fetching order history) must be protected and require a valid Firebase ID Token.
*   The backend middleware (e.g., `app/auth/middleware.py`) should handle token verification for relevant routes.

## 3. Order Management

Clients can create new orders and track their existing orders.

### 3.1. Creating a New Order:

*   **Endpoint**: `POST /api/client/orders` (refer to `app/api/client_routes.py`).
*   **Request Body**: The client sends order details (schema defined in `app/schemas/order_schemas.py`):
    ```json
    {
      "order_type": "ride",
      "pickup_address": "string",
      "pickup_latitude": "string",
      "pickup_longitude": "string",
      "dropoff_address": "string",
      "dropoff_latitude": "string",
      "dropoff_longitude": "string",
      "distance_km": "string",
      "special_instructions": "string",
      "patient_details": "string",
      "medical_items": "string"
    }
    ```
*   **Authentication**: Requires Firebase ID Token.
*   **Response**: Upon successful creation, the API returns the newly created order details, including an `order_id`.
    ```json
    {
      "id": "string",
      "client_id": "string",
      "driver_id": null,
      "order_type": "ride",
      "status": "pending",
      "pickup_address": "string",
      "pickup_latitude": "string",
      "pickup_longitude": "string",
      "dropoff_address": "string",
      "dropoff_latitude": "string",
      "dropoff_longitude": "string",
      "price": null,
      "distance_km": null,
      "special_instructions": "string",
      "created_at": "2023-10-27T10:00:00Z",
      "payment_status": "pending",
      "total_paid": null,
      "total_refunded": null
    }
    ```

### 3.1.1. Estimating Order Cost:

*   **Endpoint**: `POST /api/client/orders/estimate` (refer to `app/api/client_routes.py`).
*   **Request Body**: The client sends estimation parameters (schema defined in `app/schemas/order_schemas.py`):
    ```json
    {
      "service_type": "string",
      "pickup_latitude": 0.0,
      "pickup_longitude": 0.0,
      "dropoff_latitude": 0.0,
      "dropoff_longitude": 0.0,
      "passenger_count": 1,
      "vehicle_type": "string",
      "mobility_needs": ["string"],
      "transport_type": "string",
      "package_size": "string",
      "delivery_time_preference": "string"
    }
    ```
*   **Authentication**: Requires Firebase ID Token.
*   **Response**: Returns cost estimation details.
    ```json
    {
      "estimate": {
        "base_fare": 0.0,
        "distance_fare": 0.0,
        "service_fee": 0.0,
        "total": 0.0,
        "estimated_duration_minutes": 0,
        "currency": "string",
        "surge_multiplier": 0.0,
        "medical_surcharge": 0.0,
        "package_surcharge": 0.0,
        "delivery_fee": 0.0
      },
      "valid_until": "string",
      "special_instructions": "string"
    }
    ```

### 3.2. Viewing Order History:

*   **Endpoint**: `GET /api/client/orders` (refer to `app/api/client_routes.py`).
*   **Authentication**: Requires Firebase ID Token.
*   **Response**: Returns a list of orders placed by the authenticated client.
    ```json
    [
      {
        "id": "string",
        "client_id": "string",
        "driver_id": "string",
        "order_type": "ride",
        "status": "pending",
        "pickup_address": "string",
        "pickup_latitude": "string",
        "pickup_longitude": "string",
        "dropoff_address": "string",
        "dropoff_latitude": "string",
        "dropoff_longitude": "string",
        "price": 0.0,
        "distance_km": 0.0,
        "special_instructions": "string",
        "created_at": "2023-10-27T10:00:00Z",
        "payment_status": "pending",
        "total_paid": 0.0,
        "total_refunded": 0.0
      }
    ]
    ```

### 3.3. Tracking Order Status:

*   **Via API**: Clients can poll `GET /api/client/orders/{order_id}` for status updates.
*   **Via WebSocket**: For real-time updates, clients should connect to the WebSocket endpoint and subscribe to order updates (see Section 6).
    *   The client sends a message with `{"type": "subscribe_order", "order_id": "ORDER_ID"}` to subscribe.
    *   The backend (e.g., `app/services/order_service.py` and `app/api/websocket_routes.py`) would publish status changes (e.g., "confirmed", "preparing", "out_for_delivery", "delivered", "cancelled") to subscribed clients.

## 4. Payment Management

Clients need to handle payments for their orders, including creating payments, processing transactions through payment gateways, and viewing payment history.

### 4.1. Creating a Payment:

*   **Endpoint**: `POST /api/payments/create` (refer to `app/api/payment_routes.py`).
*   **Request Body**: The client sends payment details (schema defined in `app/schemas/payment_schemas.py`):
    ```json
    {
      "client_id": "string",
      "request_id": "string",
      "amount": 0.0,
      "payment_method": "string",
      "payment_type": "client_payment",
      "currency": "ZAR",
      "gateway": "paystack"
    }
    ```
*   **Authentication**: Requires Firebase ID Token.
*   **Response**: Returns payment details or gateway-specific redirect information.
    ```json
    {
      "id": "string",
      "client_id": "string",
      "request_id": "string",
      "amount": 0.0,
      "payment_date": null,
      "payment_method": "string",
      "status": "pending",
      "transaction_id": null,
      "created_at": "2023-10-27T10:00:00Z",
      "updated_at": "2023-10-27T10:00:00Z"
    }
    ```

### 4.2. Paystack Payment Integration:

*   **Initialize Payment**: `POST /api/payments/paystack/initialize`
    *   Request Body: Same as Create Payment with `"gateway": "paystack"`.
    *   Response: Returns authorization URL for client redirection.
    ```json
    {
      "payment": { /* payment details */ },
      "access_code": "string",
      "authorization_url": "https://checkout.paystack.com/..."
    }
    ```
*   **Verify Payment**: `GET /api/payments/paystack/verify/{reference}`
    *   Used to manually verify payment status after client redirection.

### 4.3. Payfast Payment Integration:

*   **Create Payment**: Use `POST /api/payments/create` with `"gateway": "payfast"`.
*   **Query Transaction**: `GET /api/payments/query/{pf_payment_id}`
    *   Server-side verification of Payfast transaction status.

### 4.4. Viewing Payment History:

*   **Get Order Payments**: `GET /api/payments/order/{order_id}`
    *   Returns all payments for a specific order.
*   **Get User Payments**: `GET /api/payments/user/{user_id}?payment_type=client_payment`
    *   Returns all payments for the authenticated user.

### 4.5. Refunds:

*   **Get Order Refunds**: `GET /api/payments/refunds/order/{order_id}`
    *   Returns refund information for an order.
    ```json
    [
      {
        "id": "string",
        "payment_id": "string",
        "order_id": "string",
        "amount": 0.0,
        "reason": "string",
        "status": "pending",
        "processed_at": null,
        "created_at": "2023-10-27T10:00:00Z",
        "updated_at": "2023-10-27T10:00:00Z"
      }
    ]
    ```

## 5. Real-time Driver Tracking

Clients can track the assigned driver's location in real-time once an order is "out_for_delivery".

### 5.1. How it Works:

1.  **Driver Location Updates**: The driver's application periodically sends its current latitude and longitude to the backend (likely via `app/api/driver_routes.py` or WebSocket messages).
2.  **Backend Processing**: The backend (e.g., `app/services/driver_service.py`) stores/updates the driver's current location, associating it with their active order.
3.  **Client Subscription**: The client application, upon an order becoming "out_for_delivery", subscribes to driver location updates via WebSocket.
    *   The client sends `{"type": "subscribe_order", "order_id": "ORDER_ID"}` to subscribe to location updates for that order.
4.  **WebSocket Broadcast**: The backend's WebSocket service (e.g., `app/api/websocket_routes.py` and `app/services/websocket_service.py`) broadcasts the driver's updated latitude/longitude to subscribed clients.

### 5.2. Using Latitude/Longitude Data:

*   The client application receives `{"latitude": Y, "longitude": X}` coordinates.
*   This data is used to update the driver's marker on an integrated map (e.g., Google Maps, Mapbox, Leaflet).
*   The client can also calculate Estimated Time of Arrival (ETA) based on driver location and destination, though this logic might also be provided by the backend.

## 6. WebSocket Integration

WebSockets are crucial for real-time communication (order status updates, driver tracking).

### 6.1. Establishing a Connection:

*   **Endpoint**: The client connects to the WebSocket server, e.g., `ws://yourdomain.com/ws/{user_id}` or `wss://yourdomain.com/ws/{user_id}` where `user_id` is the Firebase UID. (Refer to `app/api/websocket_routes.py`).
*   The backend will validate the user_id before establishing the connection.

### 6.2. Subscribing to Events:

Once connected, the client needs to send messages to subscribe to specific events/topics. The exact message format for subscription depends on the backend implementation.

*   **Example Subscription Message (Client to Server)**:
    ```json
    {
      "type": "subscribe_order",
      "order_id": "ORDER_ID_123"
    }
    ```

### 6.3. Handling Incoming Messages (Server to Client):

The client listens for messages from the server on subscribed topics.

*   **Order Status Update Example**:
    ```json
    {
      "type": "order_status",
      "order_id": "ORDER_ID_123",
      "status": "out_for_delivery"
    }
    ```
*   **Driver Location Update Example**:
    ```json
    {
      "type": "driver_location",
      "order_id": "ORDER_ID_123",
      "latitude": 34.052235,
      "longitude": -118.243683
    }
    ```

### 6.4. Using Lat/Lon for WebSocket:

*   For driver tracking, the `latitude` and `longitude` values received via WebSocket are the core data.
*   The client application should:
    1.  Parse these coordinates.
    2.  Update the driver's position on a map interface.
    3.  Optionally, draw a polyline to show the driver's path if historical points are sent or stored.
    4.  Ensure smooth updates on the map to reflect movement.

## 7. API Interaction Best Practices

### 7.1. Base API URL:

*   All API requests should be prefixed with the base URL (e.g., `https://api.yourdomain.com/api/v1/`). This should be configurable in the client app.

### 7.2. Common Headers:

*   `Authorization: Bearer <FIREBASE_ID_TOKEN>`: For all authenticated requests.
*   `Content-Type: application/json`: For requests sending JSON data (e.g., POST, PUT).
*   `Accept: application/json`: To indicate the client expects a JSON response.

### 7.3. Error Handling:

*   The client should gracefully handle API error responses (e.g., 400, 401, 403, 404, 500).
*   Error responses from the API should ideally follow a consistent format:
    ```json
    {
      "detail": "Error message or specific error details object"
    }
    ```
*   For 401 (Unauthorized), the client should attempt to refresh the Firebase ID token or prompt the user to re-authenticate.

## 8. Important Considerations for Client App

### 8.1. UI/UX:

*   **Clear Order Flow**: Intuitive steps for placing and tracking orders.
*   **Real-time Feedback**: Visual cues for successful actions, loading states, and errors.
*   **Map Integration**: Smooth and accurate map display for driver tracking.

### 8.2. Push Notifications:

*   Integrate Firebase Cloud Messaging (FCM) or similar for push notifications about order status changes (e.g., "Order Confirmed", "Driver Assigned", "Delivered").
*   The backend would trigger these notifications based on events in `order_service.py`.

### 8.3. Offline Support:

*   Consider caching essential data (like recent orders) for viewing offline.
*   Queue actions (like order creation attempts) to be retried when connectivity is restored. This is an advanced feature.

### 8.4. Security:

*   **Token Management**: Securely store and handle Firebase ID tokens. Do not hardcode sensitive information.
*   **Input Validation**: Validate user input on the client-side before sending to the API (though server-side validation is paramount).
*   **HTTPS**: Ensure all API and WebSocket communications are over HTTPS/WSS.

### 8.5. Data Persistence:

*   Locally store user preferences, and potentially non-sensitive session data to improve user experience.

## 9. High-Level Client Workflow Summary

1.  **App Launch**:
    *   Initialize Firebase SDK.
    *   Check current Firebase auth state.
2.  **Authentication**:
    *   If not authenticated, show Login/Sign-Up screen.
    *   User authenticates via Firebase.
    *   Client obtains Firebase ID Token.
    *   Client calls `POST /api/auth/register` with `{"firebase_uid": "FIREBASE_UID", "user_type": "client"}` to create backend user record.
    *   Client calls `POST /api/auth/client-profile` with `{"home_address": "ADDRESS"}` to create client profile.
    *   Client may call `GET /api/auth/me` to get user profile details from the backend.
3.  **WebSocket Connection**:
    *   Establish WebSocket connection to `ws://yourdomain.com/ws/{firebase_uid}` for real-time updates.
4.  **Placing an Order**:
    *   User navigates to "New Order" screen.
    *   Fills in order details (pickup, dropoff, special instructions, etc.).
    *   Submits order (POST to `/api/client/orders` with ID Token).
    *   On success, client receives order details including `id`.
    *   Client subscribes to order updates via WebSocket by sending `{"type": "subscribe_order", "order_id": "ORDER_ID"}`.
5.  **Processing Payment**:
    *   After order confirmation, user proceeds to payment.
    *   Client calls `POST /api/payments/paystack/initialize` with payment details to get Paystack authorization URL.
    *   User is redirected to Paystack checkout page.
    *   After payment completion, client can verify payment status using `GET /api/payments/paystack/verify/{reference}`.
    *   Client can view payment history using `GET /api/payments/order/{order_id}`.
6.  **Tracking an Order**:
    *   User views "My Orders" screen (GET `/api/client/orders`).
    *   Selects an active order.
    *   Client displays order status, updated in real-time via WebSocket messages with `{"type": "order_status", ...}`.
    *   If driver is assigned and en route, client displays driver's location on a map, updated via WebSocket messages with `{"type": "driver_location", ...}`.
7.  **Receiving Updates**:
    *   Client app listens for WebSocket messages and updates UI accordingly (order status, driver location).
    *   Client app receives push notifications for key events.
8.  **Logout**:
    *   Client signs out via Firebase SDK.
    *   Clear local session data and ID token.
    *   Close WebSocket connection.

This guide provides a foundational understanding for building the client application. Specific endpoint paths, request/response schemas, and WebSocket topic names should be finalized based on the actual backend implementation (primarily in `app/api/`, `app/schemas/`, and `app/services/`).
