package game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.HeroNameToolTip;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.HTMLForTextField;
   
   public final class EmployHeadButton extends ImageSelectAbleButton implements IToolTipAble
   {
      
      public function EmployHeadButton(param1:uint = 0, param2:String = "list_select", param3:String = "batlleHeroHead")
      {
         super(param1,"selected_general",param3);
         selectSkin.width = 56;
         selectSkin.height = 56;
         selectSkin.x = -3;
         selectSkin.y = -3;
         var _loc4_:Vector.<UISkin> = new Vector.<UISkin>();
         CustomToolTipManager.instance.add(this);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         CustomToolTipManager.instance.remove(this);
      }
      
      public function get toolTipData() : Object
      {
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(_tid);
         if(_loc1_ != null)
         {
            if(_loc1_.nameColor == 16777215)
            {
               return "Lv." + _loc1_.level + "  " + _loc1_.name;
            }
            return HTMLForTextField.getFontTag("Lv." + _loc1_.level + "  ",16777215,12,"Verdana") + HTMLForTextField.getFontTag(_loc1_.name,_loc1_.nameColor,12,"Verdana");
         }
         return "";
      }
      
      public function get toolTipContentClass() : Class
      {
         return HeroNameToolTip;
      }
   }
}

