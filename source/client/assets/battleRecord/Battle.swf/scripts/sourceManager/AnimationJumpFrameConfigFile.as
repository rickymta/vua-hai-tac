package sourceManager
{
   public class AnimationJumpFrameConfigFile
   {
      
      private var _xml:XML;
      
      private var frameMap:Object;
      
      private var _name:String;
      
      public function AnimationJumpFrameConfigFile()
      {
         super();
         this.frameMap = new Object();
      }
      
      public function isGapFrame(param1:uint) : Boolean
      {
         if(this.frameMap[param1] != null)
         {
            return true;
         }
         return false;
      }
      
      public function getSourceFrame(param1:uint) : int
      {
         if(this.frameMap[param1] != null)
         {
            return this.frameMap[param1];
         }
         return -1;
      }
      
      public function get xml() : XML
      {
         return this._xml;
      }
      
      public function set xml(param1:XML) : void
      {
         this._xml = param1;
         var _loc2_:uint = uint(this._xml.children().length());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.addFrameInfo(this._xml.children()[_loc3_]);
            _loc3_++;
         }
      }
      
      private function addFrameInfo(param1:XML) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         if(param1.@frame != "" && param1.@jump != "")
         {
            _loc2_ = uint(int(param1.@frame));
            _loc3_ = uint(int(param1.@jump));
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               this.frameMap[_loc2_ + 1 + _loc4_] = _loc2_;
               _loc4_++;
            }
         }
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
   }
}

