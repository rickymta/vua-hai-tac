package prize.view.ui.listUnit
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PrizeCategoryUI extends UISprite
   {
      
      private var _prizeSprite:Sprite;
      
      private var _prizeBg:UISkin;
      
      private var _prizeTitle:Label;
      
      private var _prizeStar:UISkin;
      
      private var _addDesc:Label;
      
      public var prizeContainer:Sprite;
      
      private var _ui:UISprite;
      
      public function PrizeCategoryUI(param1:String, param2:String = "", param3:int = 80, param4:int = 32)
      {
         super();
         this._prizeSprite = new Sprite();
         this.addChild(this._prizeSprite);
         this._prizeBg = UIManager.getUISkin("group_bg");
         this._prizeBg.width = 570;
         this._prizeBg.height = param3;
         this._prizeSprite.addChild(this._prizeBg);
         this._prizeTitle = new Label(param1,TextFormatLib.format_0x00a8ff_12px,null,true);
         this._prizeTitle.y = 6;
         this._prizeSprite.addChild(this._prizeTitle);
         this._prizeStar = UIManager.getUISkin("star");
         this._prizeStar.y = 4;
         this._prizeSprite.addChild(this._prizeStar);
         if(param2 != "")
         {
            this._prizeStar.x = this._prizeBg.width - this._prizeStar.width >> 1;
            this._prizeTitle.x = this._prizeStar.x - this._prizeTitle.width;
            this._addDesc = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,null,true);
            this._addDesc.x = this._prizeStar.x + this._prizeStar.width + 2;
            this._addDesc.y = 6;
            this._prizeSprite.addChild(this._addDesc);
            if(param2 == Globalization.getString("copyPrize.12"))
            {
               this._addDesc.htmlText = param2;
               this._addDesc.addEventListener(MouseEvent.CLICK,this.LookExplain);
               this._addDesc.buttonMode = true;
            }
         }
         else
         {
            this._prizeTitle.x = this._prizeBg.width - this._prizeTitle.width >> 1;
            this._prizeStar.x = this._prizeTitle.x + this._prizeTitle.width + 2;
         }
         this.prizeContainer = new Sprite();
         this.prizeContainer.x = param4;
         this.prizeContainer.y = 30;
         this._prizeSprite.addChild(this.prizeContainer);
      }
      
      private function LookExplain(param1:MouseEvent) : void
      {
         if(this._ui)
         {
            this._ui.dispose();
         }
         this._ui = new UISprite();
         this._ui.x = this._addDesc.x + 87;
         this._ui.y = this._addDesc.y + 15;
         var _loc2_:UISkin = UIManager.getUISkin("info_bg");
         _loc2_.setSize(171,98);
         this._ui.addChild(_loc2_);
         var _loc3_:Button = new Button("",null,14,UIManager.getMultiUISkin("btn_close"));
         _loc3_.addEventListener(MouseEvent.CLICK,this.closeIconInfoMC);
         _loc3_.x = 157;
         this._ui.addChild(_loc3_);
         var _loc4_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc4_.leading = 4;
         _loc4_.indent = 8;
         var _loc5_:Label = new Label("");
         _loc5_.y = 10;
         _loc5_.htmlText = Globalization.getString("copyPrize.26");
         _loc5_.setTextFormat(_loc4_);
         this._ui.addChild(_loc5_);
         this.addChild(this._ui);
      }
      
      private function closeIconInfoMC(param1:MouseEvent) : void
      {
         this._ui.dispose();
      }
   }
}

