package game.modules.equipmentExchange
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TreasureIntegralItemUI extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _integralItem:UISkin;
      
      private var _scoreContainer:Sprite;
      
      private var _redScore:Label;
      
      private var _redStar:UISkin;
      
      private var _purpleScore:Label;
      
      private var _purpleStar:UISkin;
      
      public function TreasureIntegralItemUI(param1:String, param2:int, param3:int)
      {
         super();
         this._bg = UIManager.getUISkin("treasrueLightBg");
         this.addChild(this._bg);
         this._integralItem = UIManager.getUISkin("treasureShip" + param1);
         this._integralItem.x = (86 - this._integralItem.width) / 2;
         this.addChild(this._integralItem);
         this._scoreContainer = new Sprite();
         this._scoreContainer.y = 64;
         this.addChild(this._scoreContainer);
         if(param2 > 0)
         {
            this._redScore = new Label(param2.toString(),TextFormatLib.format_verdana_0x00FF00_14px);
            this._scoreContainer.addChild(this._redScore);
            this._redStar = UIManager.getUISkin("redStar");
            this._redStar.x = this._redScore.x + this._redScore.width;
            this._scoreContainer.addChild(this._redStar);
         }
         if(param3 > 0)
         {
            this._purpleScore = new Label(param3.toString(),TextFormatLib.format_verdana_0x00FF00_14px);
            this._scoreContainer.addChild(this._purpleScore);
            if(this._redStar)
            {
               this._purpleScore.x = this._redStar.x + this._redStar.width;
            }
            this._purpleStar = UIManager.getUISkin("purpleStar");
            this._purpleStar.x = this._purpleScore.x + this._purpleScore.width;
            this._scoreContainer.addChild(this._purpleStar);
         }
         this._scoreContainer.x = (86 - this._scoreContainer.width) / 2;
      }
   }
}

