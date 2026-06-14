// Procedure to calculate dot product
PROCEDURE dot_product(v1, v2 : ARRAY_OF FLOAT, VAR ps : FLOAT)
VAR
    i : INTEGER;
BEGIN
    ps := 0.0;
    // Assuming vectors are of equal length
    FOR i FROM 0 TO v1.length - 1 DO
        ps := ps + (v1[i] * v2[i]);
    END_FOR
END

// Main Algorithm checking n pairs of vectors
ALGORITHM check_orthogonality_procedure
VAR
    v1, v2 : ARRAY_OF FLOAT[3]; // Example length 3 vectors
    ps : FLOAT;
    n, i, j : INTEGER;
BEGIN
    Write("Enter the number of vector pairs (n): ");
    Read(n);

    // Loop through n pairs of vectors
    FOR i FROM 1 TO n DO
        Write("Reading data for vector pair ", i);
        
        // Fill Vector 1
        FOR j FROM 0 TO v1.length - 1 DO
            Read(v1[j]);
        END_FOR
        
        // Fill Vector 2
        FOR j FROM 0 TO v2.length - 1 DO
            Read(v2[j]);
        END_FOR

        // Call procedure passing ps by reference
        dot_product(v1, v2, ps);

        // Check for orthogonality
        IF (ps = 0.0) THEN
            Write("Vector pair ", i, " is orthogonal.");
        ELSE
            Write("Vector pair ", i, " is NOT orthogonal. (Dot product = ", ps, ")");
        END_IF
    END_FOR
END