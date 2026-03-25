#!/bin/bash
# Test script for the REST API
# Update the BASE_URL and endpoints to match your API

BASE_URL="http://localhost:3000/api"

echo "=== Testing REST API ==="
echo ""

# Health check
echo "--- Health Check ---"
curl -s "$BASE_URL/../" | head -20
echo -e "\n"

# GET all items
echo "--- GET all items ---"
curl -s "$BASE_URL/books" | head -20
echo -e "\n"

# POST create item
echo "--- POST create item ---"
curl -s -X POST "$BASE_URL/books" \
  -H "Content-Type: application/json" \
  -d '{"title": "The Pragmatic Programmer", "author": "Hunt & Thomas", "isbn": "978-0135957059"}' | head -20
echo -e "\n"

# GET single item (update ID as needed)
echo "--- GET single item ---"
curl -s "$BASE_URL/books/1" | head -20
echo -e "\n"

# PUT update item
echo "--- PUT update item ---"
curl -s -X PUT "$BASE_URL/books/1" \
  -H "Content-Type: application/json" \
  -d '{"title": "The Pragmatic Programmer (20th Anniversary)", "author": "Hunt & Thomas", "isbn": "978-0135957059"}' | head -20
echo -e "\n"

# DELETE item
echo "--- DELETE item ---"
curl -s -X DELETE "$BASE_URL/books/1" | head -20
echo -e "\n"

# Test 404
echo "--- Test 404 ---"
curl -s "$BASE_URL/books/99999" | head -20
echo -e "\n"

echo "=== Tests Complete ==="
