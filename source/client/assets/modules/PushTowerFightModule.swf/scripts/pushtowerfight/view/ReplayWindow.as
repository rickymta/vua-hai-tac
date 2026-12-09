package pushtowerfight.view
{
   import flash.utils.Dictionary;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import pushtowerfight.mediator.PushReplayMediator;
   import pushtowerfight.model.vo.DataVO;
   import util.Globalization;
   
   public class ReplayWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ReplayWindow";
      
      public var scro:ScrollPane;
      
      public var sp:UISprite;
      
      public function ReplayWindow()
      {
         var _loc3_:UISkin = null;
         super(419,380);
         setTitleImageData(AssetManager.getImgData("service_battleTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(392,322);
         _loc1_.x = 10;
         _loc1_.y = 35;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.13"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc2_.x = 30;
         _loc2_.y = 40;
         addChild(_loc2_);
         _loc3_ = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 102;
         _loc3_.y = 40;
         _loc3_.height = 25;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("split_small_ver");
         _loc3_.x = 100;
         _loc3_.y = 64;
         _loc3_.height = 288;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.14"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc4_.x = 140;
         _loc4_.y = 40;
         addChild(_loc4_);
         _loc3_ = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 224;
         _loc3_.y = 40;
         _loc3_.height = 25;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("split_small_ver");
         _loc3_.x = 222;
         _loc3_.y = 64;
         _loc3_.height = 288;
         addChild(_loc3_);
         var _loc5_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.15"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc5_.x = 295;
         _loc5_.y = 40;
         addChild(_loc5_);
         this.scro = new ScrollPane(380,281);
         this.scro.x = 18;
         this.scro.y = 68;
         addChild(this.scro);
         this.sp = new UISprite();
         this.scro.addToPane(this.sp);
         AppFacade.instance.registerMediator(new PushReplayMediator(this));
      }
      
      public function setData(param1:DataVO) : void
      {
         var _loc5_:* = 0;
         var _loc6_:ReplayItem = null;
         var _loc2_:Dictionary = param1.report;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc3_:int = 0;
         var _loc4_:* = int(param1.bigIDOder.length - 1);
         while(_loc4_ > -1)
         {
            if(_loc2_[param1.bigIDOder[_loc4_]])
            {
               _loc5_ = int(param1.levels[param1.bigIDOder[_loc4_]].armiesID.length - 1);
               while(_loc5_ > -1)
               {
                  if(_loc2_[param1.bigIDOder[_loc4_]][param1.levels[param1.bigIDOder[_loc4_]].armiesID[_loc5_]])
                  {
                     _loc6_ = new ReplayItem();
                     _loc6_.x = 12;
                     _loc6_.y = _loc3_ * 20;
                     _loc6_.setData(_loc2_[param1.bigIDOder[_loc4_]][param1.levels[param1.bigIDOder[_loc4_]].armiesID[_loc5_]],param1,param1.bigIDOder[_loc4_],param1.levels[param1.bigIDOder[_loc4_]].armiesID[_loc5_]);
                     this.sp.addChild(_loc6_);
                     _loc3_++;
                  }
                  _loc5_--;
               }
            }
            _loc4_--;
         }
      }
   }
}

