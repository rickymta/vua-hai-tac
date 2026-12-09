package game.modules.guide.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   
   public class GuideUsePetEgg extends WindowModel
   {
      
      private var heroHead:GuideIcon;
      
      private var hearUrl:String;
      
      private var tipsTF:Label;
      
      private var newheroName:Label;
      
      private var petID:int;
      
      public function GuideUsePetEgg()
      {
         super();
         this.allowDrag = false;
         var _loc1_:UISkin = UIManager.getUISkin("guide_new_hero");
         this.addChild(_loc1_);
         this.heroHead = new GuideIcon();
         this.heroHead.x = 16;
         this.heroHead.y = 18;
         this.heroHead.setSize(70,70);
         this.addChild(this.heroHead);
         this.tipsTF = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this.tipsTF.wordWrap = true;
         this.tipsTF.width = 230;
         this.tipsTF.height = 50;
         this.tipsTF.x = 95;
         this.tipsTF.y = 50;
         this.addChild(this.tipsTF);
         var _loc2_:Button = new Button(Globalization.getString("guide.2"),null,70,UIManager.getMultiUISkin("button_big"));
         _loc2_.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         _loc2_.x = 128;
         _loc2_.y = 75;
         this.addChild(_loc2_);
         this.newheroName = new Label("",TextFormatLib.format_0xffec9f_14,[FilterLib.glow_0x272727]);
         this.newheroName.x = 105;
         this.newheroName.y = 17;
         this.addChild(this.newheroName);
      }
      
      public function setData(param1:int) : void
      {
         var xml:XML = null;
         var eggID:int = param1;
         xml = XmlManager.guideXMl.petegg.(@id == eggID)[0];
         this.hearUrl = UrlManager.getPetHeadBig(xml.@eggID);
         this.heroHead.setData(this.hearUrl);
         this.tipsTF.text = xml.@text;
         this.newheroName.text = xml.@eggName;
         this.petID = xml.@eggID;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = MainData.getInstance().bagData.userBag.getItemGridByTempID(this.petID);
         if(_loc2_ >= 0)
         {
            _loc3_ = MainData.getInstance().bagData.userBag.getGridByIndex(_loc2_).item_id;
            AppFacade.instance.sendNotification(NoticeConst.CS_USEITEM,{
               "itemID":_loc3_,
               "gid":_loc2_,
               "num":1,
               "guide":1
            });
            AppFacade.instance.sendNotification(NoticeConst.OPENSTEP_PLAY,{
               "stepid":OpenSwitchEnum.step16,
               "isArrow":true
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("guide.1")});
         }
         GuideManager.getInstance().nextStep(Step.SHIP);
         this.close();
      }
   }
}

