package game.modules.user.view
{
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.SingleToolTip;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   
   public final class ToolTipArea extends UISprite implements IToolTipAble
   {
      
      private var _showString:Object;
      
      private var _tooltipClass:Class;
      
      public function ToolTipArea(param1:int, param2:int, param3:Class = null)
      {
         super();
         this._tooltipClass = param3;
         this.graphics.beginFill(16777215,0);
         this.graphics.drawRect(0,0,param1,param2);
         this.graphics.endFill();
      }
      
      public function get toolTipData() : Object
      {
         return this.showString;
      }
      
      public function get toolTipContentClass() : Class
      {
         if(this._tooltipClass == null)
         {
            return SingleToolTip;
         }
         return this._tooltipClass;
      }
      
      public function get showString() : Object
      {
         return this._showString;
      }
      
      public function set showString(param1:Object) : void
      {
         this._showString = param1;
         CustomToolTipManager.instance.remove(this);
         if(this._showString != null)
         {
            CustomToolTipManager.instance.add(this);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._tooltipClass = null;
         this._showString = null;
      }
      
      public function set tooltipClass(param1:Class) : void
      {
         this._tooltipClass = param1;
      }
   }
}

