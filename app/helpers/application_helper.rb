module ApplicationHelper

    def current_class?(active_path)
        if request.path.starts_with?(active_path)
            return "text-black group flex gap-x-3 rounded-md p-1 text-sm leading-6 font-semibold hover:text-white hover:bg-gray-800 bg-gray-200 px-10"
        else
            return "text-black group flex gap-x-3 rounded-md p-1 text-sm leading-6 font-normal hover:text-white hover:bg-gray-800 px-10"
        end

    end

    def current_top_nav?(active_path)
        if request.path === active_path
            return "text-base  font-medium py-4 my-0 h-full text-black after:content-[''] after:absolute after:h-slim after:w-1/2 after:left-0 after:bottom-0 after:bg-black "
        else
            return "text-base font-medium py-4 h-full text-gray-500"
        end
    end

    def user_nav?(active_path)
        if request.path === active_path
            return "text-red-900 after:absolute after:h-slim after:w-full after:left-0 after:bottom-0 after:bg-black"
        else
            return "text-base font-medium py-4 h-full text-gray-600"
        end
    end

    def format_date(object)
        object.strftime("%b %d, %Y")
    end

    def set_completed_status(status)
        case status

        when "completed"
            "border-green-600"
        when "uncompleted"
            "border-gray-500"
        else
        ""
        end
    end

    def set_checker (check)
        case check 
        when "completed"
            "✓"
         when "uncompleted"
            ""
        else 
            ""
        end      
    end
   
    def set_completed_task(status)
        case status

        when "completed"
            "border-green-600"
        when "uncompleted"
            "border-gray-500"
        else
        ""
        end
    end

    def set_checker_task (check)
        case check 
        when "completed"
            "✓"
         when "uncompleted"
            ""
        else 
            ""
        end      
    end

    def set_header(active_path)

        case active_path
       
        when new_policy_path, policies_path
            "Policy Manager"
      
        when integrations_path
            "Integration"

        when users_path
            "User Management"

        when groups_path
            "Group Management"

        when devices_path
            "Device Manager"

        when root_path, home_path, employee_journey_path
            "Getting Started"

        when preferences_path, user_permissions_preferences_path, notifications_preferences_path
            "Settings"
          
        when sign_in_path
            "Onboarding"

        when vendors_path, new_vendor_path
            "Vendors"
        when frameworks_path, requirement_path
            "Frameworks"
          
        when policy_manager_policies_path, new_policy_path
            "Policy Manager"
        else
            ""
        end
        
    end

    def set_empt_status(status)
        case status
        
        when "Unknown", "draft", "Draft"
            "text-orange-300"
        when "Active", "Submitted" 
            "text-green-500"
        when "Exited", "Published"
            "text-red-500"
        when "Offboarded"
            "text-red-500"
        when "archived"
            "text-blue-500"
        else
            ""
        end
    end


    def set_task_class(status)
        case status
        when "Completed"
            "flex items-center justify-center text-white bg-green-400 rounded w-4 h-4 mr-1"
        when "Pending"
            "flex items-center justify-center text-white bg-orange-400 rounded w-4 h-4 mr-1 text-xs"
        else
            "flex items-center justify-center text-white rounded w-4 h-4 mr-1"
        end
    end


    def status_color(status)
        case status
        when "Inactive"
            "flex-none rounded-full p-1 text-gray-400 bg-gray-400/10"
        when "Draft"
            "flex-none rounded-full p-1 text-orange-300 bg-orange-400/10"
        when "Published"
            "flex-none rounded-full p-1 text-green-500 bg-green-900/10"
        when "Archived"
            "flex-none rounded-full p-1 text-gray-400 bg-gray-400/10"
        end
    end


    def set_marker(mark)

        case mark
        when "Completed"
           "&#10003;"
        when "Pending"
            "&#9888;"
        else
            ""
        end
    end

    def display_status(status)
        case status
        when "Pending"
            return 'rounded-md whitespace-nowrap mt-0.5 px-1.5 py-0.5 text-xs font-medium ring-1 ring-inset text-gray-600 bg-gray-50 ring-gray-500/10'
        when "Accepted"
            return 'rounded-md whitespace-nowrap mt-0.5 px-1.5 py-0.5 text-xs font-medium ring-1 ring-inset text-green-700 bg-green-50 ring-green-600/20'
        else
            'rounded-md whitespace-nowrap mt-0.5 px-1.5 py-0.5 text-xs font-medium ring-1 ring-inset'
        end
    end
end
