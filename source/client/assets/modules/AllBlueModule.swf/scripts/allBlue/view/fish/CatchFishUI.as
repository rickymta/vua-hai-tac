package allBlue.view.fish
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.view.component.FishMove;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import util.Globalization;
   
   public class CatchFishUI extends UISprite
   {
      
      public static const KRILL_NUM_MAX:int = 10;
      
      public static const NAME:String = "CatchFishWin";
      
      public var tankCloseBtn:ImgButton;
      
      public var startCatchBtn:ImgButton;
      
      public var clickCatchBtn:ImgButton;
      
      private var _krillSprite:Sprite;
      
      private var _fishKrillList:Array = [];
      
      public function CatchFishUI()
      {
         var _loc6_:Array = null;
         var _loc7_:MovieClip = null;
         var _loc8_:FishMove = null;
         var _loc9_:int = 0;
         super();
         this.tankCloseBtn = new ImgButton(UIManager.getMultiUISkin("tankCloseBtn"));
         this.tankCloseBtn.x = 408;
         this.tankCloseBtn.y = 46;
         this.addChild(this.tankCloseBtn);
         var _loc1_:UISkin = UIManager.getUISkin("fishTank");
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("fishNet");
         _loc2_.x = 320;
         _loc2_.y = 374;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("fishCatchBtnBg");
         _loc3_.x = 330;
         _loc3_.y = 430;
         this.addChild(_loc3_);
         this.startCatchBtn = new ImgButton(UIManager.getMultiUISkin("startCatchBtn"));
         this.startCatchBtn.x = 370;
         this.startCatchBtn.y = 430;
         this.clickCatchBtn = new ImgButton(UIManager.getMultiUISkin("catchBtn"));
         this.clickCatchBtn.x = 370;
         this.clickCatchBtn.y = 430;
         this.clickCatchBtn.setToolTip(Globalization.getString("allBlueFish.71"),UISprite.RIGHT_BOTTOM);
         this._krillSprite = new Sprite();
         this._krillSprite.x = 76;
         this._krillSprite.y = 192;
         this.addChild(this._krillSprite);
         var _loc4_:Array = AllBlueManager.instance.getAppFishIds();
         var _loc5_:int = 0;
         while(_loc5_ < KRILL_NUM_MAX)
         {
            _loc6_ = _loc4_[_loc5_].split("|");
            _loc7_ = AssetManager.getMc(_loc6_[2]);
            _loc8_ = new FishMove(_loc7_,40,20,230,160,false);
            _loc9_ = int(_loc6_[0]);
            this._fishKrillList.push({
               "krillId":_loc9_,
               "krillMc":_loc8_
            });
            _loc5_++;
         }
      }
      
      public function showStartCatch() : void
      {
         var _loc1_:FishMove = null;
         this.addChild(this.startCatchBtn);
         this.clickCatchBtn.parent && this.clickCatchBtn.parent.removeChild(this.clickCatchBtn);
         while(this._krillSprite.numChildren)
         {
            _loc1_ = this._krillSprite.removeChildAt(0) as FishMove;
            _loc1_.remove();
         }
      }
      
      public function fishEnter(param1:Array) : void
      {
         var _loc2_:FishMove = null;
         var _loc3_:int = 0;
         this.startCatchBtn.parent && this.startCatchBtn.parent.removeChild(this.startCatchBtn);
         this.addChild(this.clickCatchBtn);
         var _loc4_:int = int(param1.length);
         var _loc5_:int = 0;
         while(_loc5_ < KRILL_NUM_MAX)
         {
            _loc2_ = this._fishKrillList[_loc5_].krillMc as FishMove;
            _loc3_ = int(this._fishKrillList[_loc5_].krillId);
            if(param1.indexOf(_loc3_) != -1)
            {
               _loc2_.add();
               _loc2_.move();
               _loc2_.lastX = 76 + Math.random() * 300;
               _loc2_.lastY = Math.random() * 160;
               this._krillSprite.addChild(_loc2_);
            }
            else
            {
               _loc2_.remove();
            }
            _loc5_++;
         }
      }
   }
}

