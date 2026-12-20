# we get base image FROM command 
FROM python:3.14-slim

#we provide a directory to store all data
WORKDIR /app

#we we copy all dependancies/reuirements to workdirectory
COPY requirements.txt .

#then we run pip for python and no cache for not install python again and again and its reduce size
RUN pip install --no-cache-dir -r requirements.txt

#this will copy all file source to destination
COPY . .

#in this we assign port for our app
EXPOSE 5000

#this is final command where we run our file
CMD ["python","app.py"]