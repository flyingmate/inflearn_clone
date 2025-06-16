# README

# prompt
- 관리자에서 삭제 버튼이 동작하지 않아
- admin/payments 

ActiveRecord::AssociationNotFoundError in Admin::Payments#index
Showing /Users/james/Development/ruby/inflearn_clone/app/views/admin/payments/index.html.erb where line #16 raised:

Association named 'courses' was not found on Payment; perhaps you misspelled it?
Extracted source (around line #16):
14
15
16
17
18
19
              
    </thead>
    <tbody class="bg-white divide-y divide-gray-200">
      <% @payments.each do |payment| %>
        <tr>
          <td class="px-6 py-4 whitespace-nowrap">
            <div class="text-sm font-medium text-gray-900"><%= payment.id %></div>

Rails.root: /Users/james/Development/ruby/inflearn_clone

Application Trace | Framework Trace | Full Trace
app/views/admin/payments/index.html.erb:16