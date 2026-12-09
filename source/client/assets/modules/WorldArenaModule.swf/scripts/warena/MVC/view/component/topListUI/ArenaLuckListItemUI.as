package warena.MVC.view.component.topListUI
{
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   import util.Globalization;
   import warena.model.toplist.ArenaLuckListItemModel;
   
   public class ArenaLuckListItemUI extends UISprite
   {
      
      protected var _data:ArenaLuckListItemModel;
      
      protected var position:Label;
      
      protected var nameOfPlayer:Label;
      
      protected var gold:Label;
      
      protected var box:UIBox;
      
      public var sexImg:UISkin;
      
      public var mingCiValue:Label;
      
      public var mingZiValue:Label;
      
      public var dengjiValue:Label;
      
      public function ArenaLuckListItemUI(param1:ArenaLuckListItemModel = null)
      {
         super();
         this.data = param1;
         this.mingCiValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.mingCiValue.width = 25;
         this.mingCiValue.height = 20;
         this.mingCiValue.x = -5;
         this.mingCiValue.y = 0;
         this.addChild(this.mingCiValue);
         this.mingZiValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.mingZiValue.x = 52;
         this.mingZiValue.y = 0;
         this.mingCiValue.width = 115;
         this.mingCiValue.height = 20;
         this.addChild(this.mingZiValue);
         this.dengjiValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.dengjiValue.x = 120;
         this.dengjiValue.y = 1;
         this.mingCiValue.width = 40;
         this.mingCiValue.height = 20;
         this.addChild(this.dengjiValue);
      }
      
      public function reset() : void
      {
         this.mingCiValue.text = "";
         this.mingZiValue.text = "";
         this.dengjiValue.text = "";
         if(this.sexImg)
         {
            DisplayHelper.removeFromStage(this.sexImg);
         }
      }
      
      public function get data() : ArenaLuckListItemModel
      {
         return this._data;
      }
      
      public function set data(param1:ArenaLuckListItemModel) : void
      {
         var _loc2_:Boolean = false;
         this._data = param1;
         if(this.data != null)
         {
            this.mingCiValue.text = this.data.position;
            if(this.data.nameOfPlayer == null || this.data.nameOfPlayer == "")
            {
               this.data.nameOfPlayer = Globalization.getString("arena.28");
            }
            this.mingZiValue.text = this.data.nameOfPlayer;
            this.dengjiValue.text = this.data.gold.toString();
            if(this.sexImg)
            {
               DisplayHelper.removeFromStage(this.sexImg);
            }
            if(this.data.uid > 0)
            {
               _loc2_ = Boolean(RolesManager.instance.getSexIsMan(this.data.utid));
               if(_loc2_)
               {
                  this.sexImg = UIManager.getUISkin("boy");
                  this.sexImg.y = -4;
               }
               else
               {
                  this.sexImg = UIManager.getUISkin("girl");
                  this.sexImg.y = -6;
               }
               this.sexImg.x = 34;
               this.sexImg.width = 19;
               this.sexImg.height = 24;
               this.addChild(this.sexImg);
               this.mingZiValue.x = 52;
            }
            else
            {
               this.mingZiValue.x = 42;
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._data = null;
      }
   }
}

