package taskActivity.view.item
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class MaskUI extends UISprite
   {
      
      private var sp:UISprite;
      
      public function MaskUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("taskActivity_bg4");
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.width = 190;
         _loc1_.height = 130;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("taskActivity_bg5");
         _loc2_.x = 0;
         _loc2_.y = 0;
         _loc2_.width = 190;
         _loc2_.height = 130;
         this.addChild(_loc2_);
         this.sp = new UISprite();
         this.sp.x = 0;
         this.sp.y = 0;
         this.sp.mouseChildren = false;
         this.sp.mouseEnabled = false;
         this.addChild(this.sp);
         this.mouseEnabled = false;
         this.mouseChildren = false;
      }
      
      public function setDate(param1:String, param2:Boolean) : void
      {
         var _loc9_:UISkin = null;
         var _loc10_:UISkin = null;
         this.sp.clearAllChild(this.sp);
         if(param2)
         {
            this.sp.rotationZ = -30;
            this.sp.x = -12;
            this.sp.y = 54;
            _loc9_ = UIManager.getUISkin("taskActivity_open");
            _loc9_.x = 68;
            _loc9_.y = 60;
            _loc9_.cacheAsBitmap = true;
            this.sp.addChild(_loc9_);
         }
         else
         {
            this.sp.x = 0;
            this.sp.y = 0;
            this.sp.rotation = 0;
         }
         var _loc3_:Array = param1.split("");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 18;
         var _loc6_:int = 38;
         var _loc7_:int = 27;
         var _loc8_:int = 0;
         while(_loc8_ < _loc4_)
         {
            switch(_loc3_[_loc8_])
            {
               case "o":
                  _loc10_ = UIManager.getUISkin("taskActivity_to");
                  _loc10_.x = 38;
                  _loc10_.y = 27;
                  break;
               case "m":
                  _loc10_ = UIManager.getUISkin("taskActivity_mon");
                  _loc5_ = 22;
                  _loc10_.x = _loc6_;
                  _loc10_.y = _loc7_;
                  _loc6_ += _loc5_;
                  break;
               case "d":
                  _loc10_ = UIManager.getUISkin("taskActivity_day");
                  _loc5_ = 22;
                  _loc10_.x = _loc6_;
                  _loc10_.y = _loc7_;
                  _loc6_ += _loc5_;
                  break;
               case "0":
               case "1":
               case "2":
               case "3":
               case "4":
               case "5":
               case "6":
               case "7":
               case "8":
               case "9":
                  _loc5_ = 18;
                  _loc10_ = UIManager.getUISkin("taskActivity_" + _loc3_[_loc8_]);
                  _loc10_.x = _loc6_;
                  _loc10_.y = _loc7_;
                  _loc6_ += _loc5_;
            }
            _loc10_.cacheAsBitmap = true;
            this.sp.addChild(_loc10_);
            _loc8_++;
         }
      }
   }
}

