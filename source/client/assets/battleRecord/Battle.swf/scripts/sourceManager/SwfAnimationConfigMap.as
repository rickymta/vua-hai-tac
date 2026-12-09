package sourceManager
{
   import flash.utils.Dictionary;
   
   public class SwfAnimationConfigMap
   {
      
      private var map:Dictionary;
      
      public function SwfAnimationConfigMap()
      {
         super();
         this.map = new Dictionary();
      }
      
      public function pushConfigFile(param1:XML) : void
      {
         var _loc5_:XML = null;
         var _loc6_:AnimationJumpFrameConfigFile = null;
         var _loc2_:XMLList = param1.children();
         var _loc3_:uint = uint(_loc2_.length());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_];
            _loc6_ = new AnimationJumpFrameConfigFile();
            _loc6_.name = param1.@id + "_" + _loc5_.@actionName;
            _loc6_.xml = _loc5_;
            this.map[param1.@id + "_" + _loc5_.@actionName] = _loc6_;
            _loc4_++;
         }
      }
      
      public function hasActionConfig(param1:String) : Boolean
      {
         if(this.map[param1] != null)
         {
            return true;
         }
         return false;
      }
      
      public function getActionConfig(param1:String) : AnimationJumpFrameConfigFile
      {
         return this.map[param1] as AnimationJumpFrameConfigFile;
      }
      
      public function dispose() : void
      {
         this.map = new Dictionary();
      }
   }
}

