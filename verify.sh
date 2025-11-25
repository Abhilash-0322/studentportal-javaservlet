#!/bin/bash
echo "=========================================="
echo "Student Portal - Verification Script"
echo "=========================================="
echo ""

echo "1. Checking Java files..."
JAVA_COUNT=$(find src/main/java -name "*.java" | wc -l)
echo "   Found $JAVA_COUNT Java files"
find src/main/java -name "*.java" | sort

echo ""
echo "2. Checking JSP files..."
JSP_COUNT=$(find src/main/webapp -name "*.jsp" | wc -l)
echo "   Found $JSP_COUNT JSP files"
find src/main/webapp -name "*.jsp" | sort

echo ""
echo "3. Checking configuration files..."
if [ -f pom.xml ]; then echo "   ✓ pom.xml"; else echo "   ✗ pom.xml MISSING"; fi
if [ -f src/main/webapp/WEB-INF/web.xml ]; then echo "   ✓ web.xml"; else echo "   ✗ web.xml MISSING"; fi

echo ""
echo "4. Checking documentation..."
if [ -f README.md ]; then echo "   ✓ README.md"; else echo "   ✗ README.md MISSING"; fi
if [ -f QUICKSTART.md ]; then echo "   ✓ QUICKSTART.md"; else echo "   ✗ QUICKSTART.md MISSING"; fi
if [ -f ARCHITECTURE.md ]; then echo "   ✓ ARCHITECTURE.md"; else echo "   ✗ ARCHITECTURE.md MISSING"; fi
if [ -f PROJECT_SUMMARY.md ]; then echo "   ✓ PROJECT_SUMMARY.md"; else echo "   ✗ PROJECT_SUMMARY.md MISSING"; fi

echo ""
echo "5. Building project..."
mvn clean package -q
if [ $? -eq 0 ]; then
    echo "   ✓ Build successful"
    if [ -f target/studentportal.war ]; then
        WAR_SIZE=$(ls -lh target/studentportal.war | awk '{print $5}')
        echo "   ✓ WAR file created: $WAR_SIZE"
    else
        echo "   ✗ WAR file not found"
    fi
else
    echo "   ✗ Build failed"
fi

echo ""
echo "6. Verifying WAR contents..."
echo "   Classes in WAR:"
jar tf target/studentportal.war | grep "\.class$" | wc -l | xargs echo "     "
echo "   JSPs in WAR:"
jar tf target/studentportal.war | grep "\.jsp$" | wc -l | xargs echo "     "

echo ""
echo "=========================================="
echo "Verification Complete!"
echo "=========================================="
echo ""
echo "To deploy:"
echo "  cp target/studentportal.war \$TOMCAT_HOME/webapps/"
echo ""
echo "To access:"
echo "  http://localhost:8080/studentportal"
echo ""
