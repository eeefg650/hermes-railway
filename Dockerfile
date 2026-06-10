FROM ubuntu:22.04

# מניעת שאלות אינטראקטיביות בזמן התקנה
ENV DEBIAN_FRONTEND=noninteractive

# התקנת תלויות בסיסיות
RUN apt-get update && apt-get install -y \
    git \
    curl \
    bash \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# התקנת הרמס
RUN curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash

# הוספת הרמס לנתיב
ENV PATH="/root/.hermes/bin:/root/.local/bin:$PATH"

# תיקיית עבודה
WORKDIR /app

# פקודת הפעלה
CMD ["hermes"]
