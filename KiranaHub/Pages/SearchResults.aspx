<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SearchResults.aspx.cs" Inherits="KiranaHub.Pages.SearchResults" %>



<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Search Results for:
        <asp:Label ID="lblSearchTerm" runat="server"></asp:Label></h2>

    <asp:Repeater ID="rptResults" runat="server">
        <ItemTemplate>
            <div class="search-result">
                <h3><%# Eval("ProductName") %></h3>
                <p>Price: <%# Eval("Price", "{0:C}") %></p>
                <a href='Products.aspx?id=<%# Eval("ProductID") %>'>View Details</a>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Label ID="lblNoResults" runat="server" Text="No products found." Visible="false"></asp:Label>
</asp:Content>
