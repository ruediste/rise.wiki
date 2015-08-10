_how RISE handles errors_

# Error Handling

Rise disticts two kinds of errors: errors during startup and error during request handling. In addition, the appropriate handing depends on the current stage. In production mode, very little infomation about the error is revealed for security reasons. In testing mode, details about the error are provided. In development mode, the option to drop-and-create the database is offered.

# Startup Errors
A startup error occurs when the server cannot start the non-restartable or the restartable application. Since the application is not started sucessfully, the error handlers have minimal dependencies on the rest of the system and send a very basic response.

In production mode, a `SC_SERVICE_UNAVAILABLE(503)` is returned, along with a generic error message. In testing mode, the exception is included in the response. In development mode, a button to drop-and-create the database is also available. 

# Request Handling Errors
Request handling errors occur with a fully started server, so the handlers can take full advantage of the framework. 

In production mode, no information about the error is revealed. A UUID is generated which is included in the server logs as well as presented to the user. Optionally a feedback form can be included.

In testing mode, details of the error are presented in addition. In development mode, a drop-and-create database option is also present.

# Startup Error Architecture
If an error occurs during startup of the non-restartable application, the exception is stored. All requests are handled by the configured `startupErrorHandler` of the `CoreNonRestartableConfiguration`. The handler is invoked with the exception as parameter.

# Request Handling Error Architecture
For request handling errors, the normal framework infrastructure is used to show the error, starting with a `StringActionInvocation`. If an error occurs during the error handling, the startup error handler is used.

# Stack Trace Filtering
Often stack traces contain many stack frames from framework code. These stack traces distract from the application code. This is avoided by a `StackTraceFilter`, which is configured in the non restartable configuration. By default, the filter will filter stack frames which are not part of the base package of the application. If more than three filtered stack frames appear in a row, the first and the last one will be kept. The rest of the frames will be replaced with a single frame, stating how many frames are omissed.

By default, this filter is only set in development mode.