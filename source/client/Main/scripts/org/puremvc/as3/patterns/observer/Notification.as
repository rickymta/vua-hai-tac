package org.puremvc.as3.patterns.observer
{
   import org.puremvc.as3.interfaces.*;
   
   public class Notification implements INotification
   {
      
      private static const notificationPool:Vector.<Notification> = new Vector.<Notification>(0);
      
      private var name:String;
      
      private var type:String;
      
      private var body:Object;
      
      public function Notification(param1:String, param2:Object = null, param3:String = null)
      {
         super();
         this.name = param1;
         this.body = param2;
         this.type = param3;
      }
      
      public static function fromPool(param1:String, param2:Object = null, param3:String = null) : Notification
      {
         if(notificationPool.length)
         {
            return notificationPool.pop().reset(param1,param2,param3);
         }
         return new Notification(param1,param2,param3);
      }
      
      public static function toPool(param1:Notification) : void
      {
         param1.body = null;
         notificationPool.push(param1);
      }
      
      public function getName() : String
      {
         return this.name;
      }
      
      public function setBody(param1:Object) : void
      {
         this.body = param1;
      }
      
      public function getBody() : Object
      {
         return this.body;
      }
      
      public function setType(param1:String) : void
      {
         this.type = param1;
      }
      
      public function getType() : String
      {
         return this.type;
      }
      
      public function toString() : String
      {
         var _loc1_:String = "Notification Name: " + this.getName();
         _loc1_ += "\nBody:" + (this.body == null ? "null" : this.body.toString());
         return _loc1_ + ("\nType:" + (this.type == null ? "null" : this.type));
      }
      
      private function reset(param1:String, param2:Object, param3:String) : Notification
      {
         this.name = param1;
         this.body = param2;
         this.type = param3;
         return this;
      }
   }
}

