Imports System
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Data
Imports System.Data.SqlClient
Imports System.Linq
Imports System.Web

Namespace ExamManagementSystem
    Public NotInheritable Class DBHelper
        Private Shared ReadOnly connString As String = GetConnString()

        Private Shared Function GetConnString() As String
            Dim conn = ConfigurationManager.ConnectionStrings("ExamDBConn")
            If conn IsNot Nothing Then
                Return conn.ConnectionString
            End If
            Return "Data Source=DESKTOP-6IIQ3JH\SQLEXPRESS;Initial Catalog=OnlineExamSystem;Integrated Security=True"
        End Function

        Public Shared Function ExecuteQuery(query As String, Optional parameters As SqlParameter() = Nothing) As DataTable
            Using conn As New SqlConnection(connString)
                Using cmd As New SqlCommand(query, conn)
                    If parameters IsNot Nothing Then
                        cmd.Parameters.AddRange(parameters)
                    End If

                    Using da As New SqlDataAdapter(cmd)
                        Dim dt As New DataTable()
                        da.Fill(dt)
                        Return dt
                    End Using
                End Using
            End Using
        End Function

        Public Shared Function ExecuteNonQuery(query As String, Optional parameters As SqlParameter() = Nothing) As Integer
            Using conn As New SqlConnection(connString)
                Using cmd As New SqlCommand(query, conn)
                    If parameters IsNot Nothing Then
                        cmd.Parameters.AddRange(parameters)
                    End If

                    conn.Open()
                    Return cmd.ExecuteNonQuery()
                End Using
            End Using
        End Function

        Public Shared Function ExecuteScalar(query As String, Optional parameters As SqlParameter() = Nothing) As Object
            Using conn As New SqlConnection(connString)
                Using cmd As New SqlCommand(query, conn)
                    If parameters IsNot Nothing Then
                        cmd.Parameters.AddRange(parameters)
                    End If

                    conn.Open()
                    Return cmd.ExecuteScalar()
                End Using
            End Using
        End Function
    End Class
End Namespace
