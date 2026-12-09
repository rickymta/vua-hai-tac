package game.modules.user.view.preciouseInherite
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.HeroNameToolTip;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import mmo.ui.control.itemList.item.IItemSelectable;
   import util.HTMLForTextField;
   
   public class SelectAndTooltipItem extends ImageSelectAbleButton implements IItemSelectable, IToolTipAble
   {
      
      private var preciouseSkin:UISkin;
      
      public function SelectAndTooltipItem(param1:uint = 0, param2:String = "list_select", param3:String = "batlleHeroHead")
      {
         super(param1,"selected_general",param3);
         selectSkin.width = 56;
         selectSkin.height = 56;
         selectSkin.x = -3;
         selectSkin.y = -3;
         CustomToolTipManager.instance.add(this);
         this.imageURLgetter = this.getHeroHeadImgURL;
      }
      
      protected function getHeroHeadImgURL(param1:uint) : String
      {
         var _loc4_:uint = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(param1);
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc4_ = uint(_loc2_.htid);
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_);
            _loc3_ = UrlManager.getHeroUrl(_loc3_);
         }
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         CustomToolTipManager.instance.remove(this);
      }
      
      public function set selectedChangeCallbackFunction(param1:Function) : void
      {
         this.selectedChangeCallBack = param1;
      }
      
      public function get itemData() : Object
      {
         return this.tid;
      }
      
      public function set itemData(param1:Object) : void
      {
         super.tid = param1 as uint;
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

