package game.modules.equipmentExchange
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SmeltIntegralItemUI extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _integralItem:UISkin;
      
      private var _scoreContainer:Sprite;
      
      private var _score:Label;
      
      private var _star:UISkin;
      
      public function SmeltIntegralItemUI(param1:String, param2:int, param3:int)
      {
         super();
         this._bg = UIManager.getUISkin("equipmentLightBg");
         this.addChild(this._bg);
         this._integralItem = UIManager.getUISkin("g" + param1);
         this._integralItem.x = (68 - this._integralItem.width) / 2;
         this.addChild(this._integralItem);
         this._scoreContainer = new Sprite();
         this._scoreContainer.y = this._integralItem.height;
         this.addChild(this._scoreContainer);
         this._score = new Label(param3.toString(),TextFormatLib.format_verdana_0x00FF00_14px);
         this._scoreContainer.addChild(this._score);
         if(param2 == 1)
         {
            this._star = UIManager.getUISkin("redStar");
         }
         else
         {
            this._star = UIManager.getUISkin("purpleStar");
         }
         this._star.x = this._score.x + this._score.width;
         this._scoreContainer.addChild(this._star);
         this._scoreContainer.x = (68 - this._scoreContainer.width) / 2;
      }
   }
}

