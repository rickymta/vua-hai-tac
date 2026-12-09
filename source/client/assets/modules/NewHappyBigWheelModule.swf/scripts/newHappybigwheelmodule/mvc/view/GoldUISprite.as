package newHappybigwheelmodule.mvc.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Linear;
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class GoldUISprite extends UISprite
   {
      
      private var _numList:Array;
      
      private var _money:int;
      
      private var _numSpt:UISprite;
      
      public function GoldUISprite()
      {
         super();
         this.initDis();
      }
      
      private function initDis() : void
      {
         var _loc3_:MovieClip = null;
         var _loc1_:UISprite = new UISprite();
         var _loc2_:UISkin = UIManager.getUISkin("goldBg");
         _loc1_.addChild(_loc2_);
         this.addChild(_loc1_);
         _loc3_ = AssetManager.getMc("BoxEffect_1");
         _loc3_.mouseEnabled = false;
         _loc3_.mouseChildren = false;
         _loc3_.x = 115;
         _loc3_.y = 55;
         this.addChild(_loc3_);
         this.initNumSpt();
      }
      
      private function initNumSpt() : void
      {
         var _loc4_:UISprite = null;
         var _loc5_:int = 0;
         var _loc6_:UISkin = null;
         this._numList = new Array();
         this._numSpt = new UISprite();
         var _loc1_:UISprite = new UISprite();
         this.addChild(_loc1_);
         _loc1_.x = 58;
         _loc1_.y = 100;
         _loc1_.addChild(this._numSpt);
         var _loc2_:UISprite = new UISprite();
         _loc2_.graphics.beginFill(16777215);
         _loc2_.graphics.drawRect(0,0,112,24);
         _loc2_.graphics.endFill();
         _loc1_.addChild(_loc2_);
         _loc2_.y = -2;
         _loc1_.mask = _loc2_;
         this._money = 0;
         var _loc3_:int = 0;
         while(_loc3_ < 6)
         {
            _loc4_ = new UISprite();
            _loc5_ = 0;
            while(_loc5_ < 10)
            {
               _loc6_ = UIManager.getUISkin("goldNum_" + _loc5_);
               _loc4_.addChild(_loc6_);
               _loc6_.y = _loc5_ * (_loc6_.height + 10);
               _loc5_++;
            }
            _loc4_.x = _loc3_ * 19;
            this._numList.push(_loc4_);
            this._numSpt.addChild(_loc4_);
            _loc3_++;
         }
      }
      
      public function setMoney(param1:int) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:UISprite = null;
         if(this._money != param1)
         {
            this._money = param1;
            _loc2_ = -31.2;
            _loc4_ = param1 / 10000;
            _loc5_ = 1;
            for each(_loc6_ in this._numList)
            {
               _loc6_.y = 0;
            }
            do
            {
               if(this._numList)
               {
                  _loc3_ = _loc4_ % 10;
                  _loc4_ /= 10;
                  TweenMax.to(this._numList[6 - _loc5_],1,{
                     "y":_loc3_ * _loc2_,
                     "ease":Linear.easeInOut
                  });
                  _loc5_++;
               }
            }
            while(_loc4_);
         }
      }
   }
}

