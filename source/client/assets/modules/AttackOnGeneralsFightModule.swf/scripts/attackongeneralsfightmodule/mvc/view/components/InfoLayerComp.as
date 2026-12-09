package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class InfoLayerComp extends UISprite
   {
      
      private var _bar:Sprite;
      
      private var _barMask1:MovieClip;
      
      private var _barMask2:MovieClip;
      
      private var _maskW:Number;
      
      private var _level:Label;
      
      private var _attackerHP:Label;
      
      private var _defenderHP:Label;
      
      private var _cd:Label;
      
      private var _attackerName:Label;
      
      private var _defenderName:Label;
      
      private var _passInfo:Label;
      
      private var _sceneBTN:SceneBTNComp;
      
      public var warGrade:WarInfoWin;
      
      public var warRepaly:WarReplayWin;
      
      public function InfoLayerComp()
      {
         super();
         this._bar = addChild(AssetManager.getObject(Texture.BAR) as Sprite) as Sprite;
         this._bar.mouseChildren = false;
         this._bar.mouseEnabled = false;
         this._barMask1 = this._bar.getChildByName("barMask1") as MovieClip;
         (this._bar.getChildByName("hp1") as MovieClip).mask = this._barMask1;
         this._barMask2 = this._bar.getChildByName("barMask2") as MovieClip;
         (this._bar.getChildByName("hp2") as MovieClip).mask = this._barMask2;
         this._maskW = this._barMask1.width;
         this._level = this._bar.addChild(new Label("",new TextFormat("微软雅黑",16,16776960),[new GlowFilter(16750848,1,6,6,2)])) as Label;
         this._level.x = 235;
         this._level.y = 5;
         this._level.autoSize = TextFieldAutoSize.CENTER;
         this._level.width = 74;
         this._cd = this._bar.addChild(new Label("",TextFormatLib.format_0xFFFFFF_14px)) as Label;
         this._cd.x = 235;
         this._cd.y = 25;
         this._cd.autoSize = TextFieldAutoSize.CENTER;
         this._cd.width = 74;
         this._attackerHP = this._bar.addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._attackerHP.x = 20;
         this._attackerHP.y = 12;
         this._attackerHP.autoSize = TextFieldAutoSize.CENTER;
         this._attackerHP.width = 210;
         this._defenderHP = this._bar.addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._defenderHP.x = 312;
         this._defenderHP.y = 12;
         this._defenderHP.autoSize = TextFieldAutoSize.CENTER;
         this._defenderHP.width = 210;
         this._attackerName = this._bar.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this._attackerName.x = 20;
         this._attackerName.y = 32;
         this._attackerName.autoSize = TextFieldAutoSize.CENTER;
         this._attackerName.width = 210;
         this._defenderName = this._bar.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this._defenderName.x = 312;
         this._defenderName.y = 32;
         this._defenderName.autoSize = TextFieldAutoSize.CENTER;
         this._defenderName.width = 210;
         var _loc1_:UISprite = this._bar.addChild(new UISprite()) as UISprite;
         _loc1_.y = 50;
         var _loc2_:UISkin = _loc1_.addChild(UIManager.getUISkin("text_bg3")) as UISkin;
         _loc2_.height = 26;
         _loc2_.visible = false;
         this._passInfo = _loc1_.addChild(new Label("",TextFormatLib.format_0xFFFFFF_14px)) as Label;
         this._passInfo.x = 10;
         this._passInfo.y = 2;
         this._sceneBTN = addChild(new SceneBTNComp()) as SceneBTNComp;
         this.warGrade = addChild(new WarInfoWin()) as WarInfoWin;
         this.warGrade.mouseChildren = false;
         this.warGrade.mouseEnabled = false;
         this.warRepaly = addChild(new WarReplayWin()) as WarReplayWin;
      }
      
      public function updatePassInfo(param1:String) : void
      {
         var _loc2_:UISprite = this._passInfo.parent as UISprite;
         this._passInfo.htmlText = param1;
         var _loc3_:UISkin = _loc2_.getChildAt(0) as UISkin;
         var _loc4_:Number = 24 + this._passInfo.textWidth;
         _loc3_.width = _loc4_;
         _loc3_.visible = true;
         _loc2_.x = this._bar.width - _loc2_.width >> 1;
      }
      
      public function updateName(param1:String, param2:String) : void
      {
         this._attackerName.text = param1;
         this._defenderName.text = param2;
      }
      
      public function updateCD(param1:String) : void
      {
         this._cd.text = param1;
      }
      
      public function attackerMask(param1:uint, param2:uint) : void
      {
         this._barMask1.scaleX = param1 / param2;
         this._attackerHP.text = param1 + "/" + param2;
      }
      
      public function defenderMask(param1:uint, param2:uint) : void
      {
         this._barMask2.scaleX = param1 / param2;
         if(param1 == 1 && param2 == 1)
         {
            this._defenderHP.text = "max/max";
         }
         else
         {
            this._defenderHP.text = param1 + "/" + param2;
         }
      }
      
      public function layout() : void
      {
         this._bar.x = Core.stgW - this._bar.width >> 1;
         this.warRepaly.x = Core.stgW - this.warRepaly.width;
         this._sceneBTN.x = Core.stgW - this._sceneBTN.width - 4;
         this._sceneBTN.y = Core.stgH - this._sceneBTN.height - 13;
      }
      
      public function get level() : Label
      {
         return this._level;
      }
      
      public function get bar() : Sprite
      {
         return this._bar;
      }
   }
}

