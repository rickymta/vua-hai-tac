package fire.view.mc
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FireworksItem extends Sprite
   {
      
      private var _goldLabel:Label;
      
      private var _ticketsLabel:Label;
      
      private var _selBg:UISkin;
      
      private var _tempId:int;
      
      private var _id:int;
      
      private var _isSelect:Boolean;
      
      public function FireworksItem(param1:int)
      {
         super();
         this._id = param1;
         this._selBg = UIManager.getUISkin("fireworksLight");
         this._selBg.visible = false;
         this.addChild(this._selBg);
         var _loc2_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc2_.x = 11;
         _loc2_.y = 12;
         _loc2_.setSize(140,198);
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("honourBorder");
         _loc3_.setSize(140,198);
         _loc3_.x = 11;
         _loc3_.y = 12;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("fireworksTitle" + param1);
         _loc4_.x = 45;
         _loc4_.y = 20;
         this.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("fireworksImg" + param1);
         _loc5_.x = this._selBg.width - _loc5_.width >> 1;
         _loc5_.y = 45;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("fireworksBorder");
         _loc6_.x = 19;
         _loc6_.y = 118;
         this.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("line2");
         _loc7_.x = 30;
         _loc7_.y = 184;
         _loc7_.width = 104;
         this.addChild(_loc7_);
         this._goldLabel = new Label("",TextFormatLib.format_0xFFF600_12px);
         this._goldLabel.y = 166;
         this._goldLabel.width = 166;
         this._goldLabel.autoSize = "center";
         addChild(this._goldLabel);
         this._ticketsLabel = new Label("",TextFormatLib.format_0xFFF600_12px);
         this._ticketsLabel.y = 185;
         this._ticketsLabel.width = 166;
         this._ticketsLabel.autoSize = "center";
         this.addChild(this._ticketsLabel);
         this.mouseChildren = false;
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollHandler);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollHandler);
      }
      
      private function onRollHandler(param1:MouseEvent) : void
      {
         if(this._isSelect)
         {
            return;
         }
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               this._selBg.visible = true;
               break;
            case MouseEvent.ROLL_OUT:
               this._selBg.visible = false;
         }
      }
      
      public function setExchangeData(param1:Array) : void
      {
         this._tempId = int(param1[0]);
         this._ticketsLabel.htmlText = StringUtil.substitute(Globalization.getString("horseFireworks.13"),param1[2]);
         this._goldLabel.htmlText = StringUtil.substitute(Globalization.getString("horseFireworks.4"),param1[3]);
      }
      
      public function set selBg(param1:Boolean) : void
      {
         this._isSelect = param1;
         this._selBg.visible = param1;
      }
      
      public function get tempId() : int
      {
         return this._tempId;
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

