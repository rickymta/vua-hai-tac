package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import game.data.group.HeroGoodWillClassItem;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   
   public final class HeroPreciousClassItemToolTip extends AbToolTipContainer
   {
      
      private var itemName:Label;
      
      private var icon:Icon;
      
      private var slotIcon:UISkin;
      
      private var des:Label;
      
      public function HeroPreciousClassItemToolTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         resizeBackGroundSize(180,100);
         this.itemName = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.itemName.x = 9;
         this.itemName.y = 9;
         this.addChild(this.itemName);
         this.des = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],false);
         this.des.multiline = true;
         this.des.wordWrap = true;
         this.des.width = 155;
         this.des.x = 11;
         this.des.y = 57;
         this.addChild(this.des);
         this.slotIcon = UIManager.getUISkin("slot_bg");
         this.slotIcon.x = 124;
         this.slotIcon.y = 7;
         this.addChild(this.slotIcon);
         this.icon = new Icon();
         this.icon.x = 125;
         this.icon.y = 8;
         this.addChild(this.icon);
      }
      
      override public function show(param1:Object = null) : void
      {
         var _loc2_:HeroGoodWillClassItem = param1 as HeroGoodWillClassItem;
         if(_loc2_)
         {
            this.itemName.text = _loc2_.name;
            this.des.text = _loc2_.des;
            this.icon.setData(_loc2_.path);
            if(this.des.length > 24)
            {
               this.setSize(180,100 + Math.ceil((this.des.length - 24) / 12) * 15);
            }
            else
            {
               this.setSize(180,100);
            }
         }
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         if(this.bgSkin)
         {
            bgSkin.width = param1;
            bgSkin.height = param2;
         }
         else
         {
            super.setSize(param1,param2);
         }
      }
   }
}

