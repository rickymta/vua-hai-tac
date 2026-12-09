package game.modules.guide.view
{
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   
   public class GuideNewHero extends WindowModel
   {
      
      private var heroHead:GuideIcon;
      
      private var hearUrl:String;
      
      private var goto:int;
      
      private var tipsTF:UISkin;
      
      private var newheroName:Label;
      
      private var step:int;
      
      public function GuideNewHero()
      {
         super();
         this.allowDrag = false;
         var _loc1_:UISkin = UIManager.getUISkin("guide_new_hero");
         this.addChild(_loc1_);
         var _loc2_:ImgButton = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         _loc2_.x = this.width - 37;
         _loc2_.y = 7;
         _loc2_.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
         this.addChild(_loc2_);
         this.heroHead = new GuideIcon();
         this.heroHead.x = 16;
         this.heroHead.y = 18;
         this.heroHead.setSize(70,70);
         this.addChild(this.heroHead);
         this.tipsTF = UIManager.getUISkin("newHeroText");
         this.tipsTF.x = 95;
         this.tipsTF.y = 50;
         this.addChild(this.tipsTF);
         var _loc3_:Button = new Button(Globalization.getString("guide.3"),null,70,UIManager.getMultiUISkin("button_big"));
         _loc3_.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         _loc3_.x = 128;
         _loc3_.y = 75;
         this.addChild(_loc3_);
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,this,Globalization.getString("guide.4"),[165,35]]);
         this.newheroName = new Label("",TextFormatLib.format_0xffec9f_14,[FilterLib.glow_0x272727]);
         this.newheroName.x = 105;
         this.newheroName.y = 17;
         this.addChild(this.newheroName);
      }
      
      public function setData(param1:int) : void
      {
         var xml:XML = null;
         var heroID:int = param1;
         xml = XmlManager.guideXMl.newhero.(@id == heroID)[0];
         this.hearUrl = UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(xml.@heroID));
         this.heroHead.setData(this.hearUrl);
         this.goto = xml.@goto;
         this.newheroName.text = xml.@heroName;
         this.step = int(xml.@step);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         MapLine.instance.findNpc(this.goto);
         if(this.step == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
         }
         this.close();
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         this.visible = false;
         this.close();
      }
   }
}

