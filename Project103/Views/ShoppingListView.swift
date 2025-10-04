import SwiftUI
import UIKit

struct ShoppingListView: View {
    
    @State private var shoppingList: [String] = ["Eggs", "Apples"]
    @State private var newItem: String = ""
    
    var body: some View {
        
        NavigationView {
            
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack {
                    
                    Text("Shopping List")
                        .font(.largeTitle)
                        .foregroundStyle(Color.blue)
                        .padding()
                    
                    // List of items in the shopping list
                    List {
                        ForEach(shoppingList, id: \.self) { item in
                            Text(item)
                        }
                    }
                    .listStyle(PlainListStyle())
                    .scrollContentBackground(.hidden)
                    
                    HStack {
                        
                        TextField("Add new shopping item...", text: $newItem)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .stroke(Color(.separator), lineWidth: 1)
                            )
                            .padding()
                        
                        Button(action: {
                            addItem(newItem)
                            newItem = ""
                        }){
                            Image(systemName: "arrowshape.up.fill")
                                .padding()
                                .background(Color.blue)
                                .foregroundStyle(Color.white)
                                .cornerRadius(30)
                        }
                        
                    } // END – HStack
                    .padding()
                    
                } // END – VStack
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.systemBackground))
                .cornerRadius(20)
                .padding()
                
            } // END – ZStack
            .navigationBarTitle("List", displayMode: .inline)
            .toolbar {
                Menu {
                    Button("Sort A -> Z") {
                        // code/action
                    }
                    
                    Button("Reversed Order") {
                        // code/action
                    }
                } label: {
                    Image(systemName: "arrow.up.arrow.down.circle")
                        .imageScale(.large)
                }
                .padding()
            } // END – toolbar
            
        } // END – NavigationView
        
    }
    
    private func addItem(_ item: String) {
        if !item.isEmpty {
            shoppingList.append(item)
        }
    }
}

#Preview {
    ShoppingListView()
}
