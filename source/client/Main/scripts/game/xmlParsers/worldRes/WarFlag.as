package game.xmlParsers.worldRes
{
   public class WarFlag
   {
      
      private var _id:uint = 0;
      
      private var _des:String = "";
      
      public function WarFlag()
      {
         super();
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function set id(param1:uint) : void
      {
         this._id = param1;
      }
      
      public function get des() : String
      {
         return this._des;
      }
      
      public function set des(param1:String) : void
      {
         this._des = param1;
      }
   }
}

