package mmo.ui.control
{
   public class ClassFactory
   {
      
      public var generator:Class;
      
      public var properties:Object;
      
      public function ClassFactory(param1:Class)
      {
         super();
         this.generator = param1;
      }
      
      public function newInstance() : *
      {
         var _loc2_:String = null;
         var _loc1_:Object = new this.generator();
         if(this.properties)
         {
            for(_loc2_ in this.properties)
            {
               _loc1_[_loc2_] = this.properties[_loc2_];
            }
         }
         return _loc1_;
      }
   }
}

