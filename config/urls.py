from django.urls import path, re_path, include

urlpatterns = [
    path('user/', include('user.urls')),
]