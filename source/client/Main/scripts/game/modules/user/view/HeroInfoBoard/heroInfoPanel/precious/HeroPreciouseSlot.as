package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import game.data.group.HeroGoodWillClassItem;
   import game.manager.UIManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   
   public class HeroPreciouseSlot extends UISprite implements IToolTipAble
   {
      
      private var _adt:HeroGoodWillClassItem;
      
      private var icon:Icon;
      
      private var slotIcon:Icon;
      
      public function HeroPreciouseSlot()
      {
         super();
         this.slotIcon = new Icon();
         this.addChild(this.slotIcon);
         this.slotIcon.x = -1;
         this.slotIcon.y = -1;
         this.slotIcon.setData(UIManager.getUISkin("slot_bg"));
         this.icon = new Icon();
         this.addChild(this.icon);
      }
      
      public function ini(param1:HeroGoodWillClassItem) : void
      {
         this._adt = param1;
         if(!this._adt.isNull)
         {
            this.icon.clear();
            this.icon.setData(this._adt.path);
            this.buttonMode = true;
            CustomToolTipManager.instance.add(this);
         }
         else
         {
            this.reset();
         }
      }
      
      public function reset() : void
      {
         if(this.icon)
         {
            this.icon.clear();
            CustomToolTipManager.instance.remove(this);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.buttonMode = false;
         this.icon = null;
         this._adt = null;
         CustomToolTipManager.instance.remove(this);
      }
      
      public function get toolTipData() : Object
      {
         return this._adt;
      }
      
      public function get toolTipContentClass() : Class
      {
         return HeroPreciousClassItemToolTip;
      }
      
      public function get adt() : HeroGoodWillClassItem
      {
         return this._adt;
      }
   }
}

