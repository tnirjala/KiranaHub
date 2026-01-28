<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="KiranaHub.Pages.Admin.ViewFeedback" %>


<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
    <style>
        .rating {
            color: #FFD700;
            font-size: 1.2rem;
        }

        .feedback-text {
            max-width: 300px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminTitle" runat="server">
    Feedback Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="container-fluid">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">Manage User Feedback</h5>
            </div>
            <div class="card-body">
                <div class="row mb-4">
                    <div class="col-md-4 col-12 text-md-right">
                        <asp:DropDownList ID="ddlFilterRating" runat="server" CssClass="form-control d-inline-block w-auto"
                            AutoPostBack="true" OnSelectedIndexChanged="ddlFilterRating_SelectedIndexChanged">
                            <asp:ListItem Value="0" Text="All Ratings" Selected="True" />
                            <asp:ListItem Value="5" Text="5 Stars" />
                            <asp:ListItem Value="4" Text="4 Stars" />
                            <asp:ListItem Value="3" Text="3 Stars" />
                            <asp:ListItem Value="2" Text="2 Stars" />
                            <asp:ListItem Value="1" Text="1 Star" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="table-responsive">
                    <asp:GridView ID="gvFeedback" runat="server" CssClass="table table-bordered table-hover"
                        AutoGenerateColumns="False" DataKeyNames="FeedbackID" OnRowCommand="gvFeedback_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="FeedbackID" HeaderText="ID" />
                            <asp:TemplateField HeaderText="Rating">
                                <ItemTemplate>
                                    <div class="rating"><%# GetStarRating(Convert.ToInt32(Eval("Rating"))) %></div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Feedback">
                                <ItemTemplate>
                                    <div class="feedback-text">
                                        <%# Eval("FeedbackText") %>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Submitted On">
                                <ItemTemplate><%# Eval("SubmittedOn", "{0:MMM dd, yyyy}") %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteFeedback"
                                        CommandArgument='<%# Eval("FeedbackID") %>' CssClass="btn btn-danger btn-sm"
                                        OnClientClick="return confirm('Are you sure you want to delete this feedback?');">
                                        <i class="fas fa-trash-alt"></i>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="alert alert-info text-center">No feedback records found.</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>


