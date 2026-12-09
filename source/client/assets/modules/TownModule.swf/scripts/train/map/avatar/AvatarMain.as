package train.map.avatar
{
   public class AvatarMain extends AvatarPart
   {
      
      private var partArr:Array;
      
      public function AvatarMain()
      {
         super();
         this.partArr = [];
      }
      
      public function addParts(param1:AvatarPart) : void
      {
         var _loc2_:int = this.partArr.indexOf(param1);
         if(_loc2_ == -1)
         {
            this.partArr.push(param1);
            param1.setAction(this.action);
            param1.isRender = this.isRender;
            param1.stop();
         }
      }
      
      override public function set isRender(param1:Boolean) : void
      {
         var _loc2_:AvatarPart = null;
         super.isRender = param1;
         for each(_loc2_ in this.partArr)
         {
            _loc2_.isRender = param1;
         }
      }
      
      override public function setDir(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:AvatarPart = null;
         super.setDir(param1,param2);
         for each(_loc3_ in this.partArr)
         {
            _loc3_.setDir(param1,param2);
         }
      }
      
      override public function setActionAndDir(param1:int, param2:int, param3:Boolean = true) : void
      {
         var _loc4_:AvatarPart = null;
         super.setActionAndDir(param1,param2,param3);
         for each(_loc4_ in this.partArr)
         {
            _loc4_.setActionAndDir(param1,param2,param3);
         }
      }
      
      public function removeParts(param1:AvatarPart) : void
      {
         var _loc2_:int = this.partArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            this.partArr.splice(_loc2_,1);
            param1.parent && param1.parent.removeChild(param1);
            param1.dispose();
         }
      }
      
      override public function goToFrame(param1:int) : void
      {
         super.goToFrame(param1);
      }
      
      public function refreshChild() : void
      {
         var _loc1_:AvatarPart = null;
         for each(_loc1_ in this.partArr)
         {
            _loc1_.goToFrame(this.startIndex + this.index - 1);
         }
      }
      
      override public function setAction(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:AvatarPart = null;
         super.setAction(param1,param2);
         for each(_loc3_ in this.partArr)
         {
            _loc3_.setAction(param1,param2);
         }
      }
      
      override protected function nextFrame() : void
      {
         if(index == loopInx)
         {
            1 + 1;
         }
         super.nextFrame();
      }
      
      public function refreshAll() : void
      {
         var _loc1_:AvatarPart = null;
         this.refresh();
         for each(_loc1_ in this.partArr)
         {
            _loc1_.refresh();
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:AvatarPart = null;
         super.dispose();
         for each(_loc1_ in this.partArr)
         {
            _loc1_.dispose();
         }
      }
   }
}

