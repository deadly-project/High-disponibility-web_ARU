for i in {1..100}; do
    echo "==== test $i ===="
    curl -s -I http://10.42.0.190 | grep X-Server
    sleep 1
done
