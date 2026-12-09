package game.modules.world.view.com
{
   import flash.events.MouseEvent;
   import mmo.ui.control.UISprite;
   
   public class SlavePanel extends UISprite
   {
      
      private var arr:Array = [];
      
      public function SlavePanel()
      {
         super();
         this.visible = false;
      }
      
      public function show(param1:Array, param2:Function) : *
      {
         var _loc8_:Object = null;
         var _loc9_:PlayerTxt = null;
         this.clear();
         var _loc3_:int = 130;
         var _loc4_:int = 25;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = _loc6_ - _loc4_;
         var _loc7_:int = 0;
         while(_loc7_ < param1.length)
         {
            _loc8_ = param1[_loc7_];
            _loc9_ = new PlayerTxt();
            _loc9_.init(_loc8_.uid,_loc8_.uname);
            addChild(_loc9_);
            this.arr.push(_loc9_);
            if(_loc7_ % 2 != 0)
            {
               _loc9_.x = _loc3_;
            }
            if(_loc7_ % 2 == 0)
            {
               _loc6_ += _loc4_;
            }
            _loc9_.y = _loc6_;
            _loc9_.addEventListener(MouseEvent.CLICK,param2);
            _loc7_++;
         }
         this.visible = Boolean(param1.length);
      }
      
      private function clear() : void
      {
         var _loc1_:UISprite = null;
         while(this.numChildren > 0)
         {
            _loc1_ = this.getChildAt(0) as UISprite;
            this.removeChildAt(0);
            _loc1_.dispose();
         }
         this.arr = [];
      }
      
      override public function dispose() : void
      {
         this.arr = null;
         super.dispose();
      }
   }
}

