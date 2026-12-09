package hire.view
{
   import flash.events.Event;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.mediator.HireHeroMediator;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class HireHeroWin extends PopUpWindow
   {
      
      private var tab:TabPane;
      
      private var curX:int = 0;
      
      private var curY:int = 0;
      
      public var myComp:MyHireHeroComp;
      
      public var unionComp:UnionHireHeroComp;
      
      private var guildTimeDay:int;
      
      public var noHeroLb:Label;
      
      public function HireHeroWin()
      {
         super(580,465);
         setTitleImageData(AssetManager.getImgData("HireModuleTitle"),-40);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("hireHero.17"),Globalization.getString("hireHero.18")],0,85,20);
         this.tab.Gap = 0;
         this.tab.x = 9 + this.curX;
         this.tab.y = 55 + this.curY + 5;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = 2 + this.curX;
         _loc1_.y = 30 + this.curY + 5;
         this.tab.selectedIndex = 0;
         this.myComp = new MyHireHeroComp();
         this.myComp.x = 15;
         this.myComp.y = 64;
         addChild(this.myComp);
         this.unionComp = new UnionHireHeroComp();
         this.unionComp.x = this.myComp.x;
         this.unionComp.y = this.myComp.y;
         this.unionComp.visible = false;
         addChild(this.unionComp);
         this.noHeroLb = new Label(Globalization.getString("hireHero.19"),TextFormatLib.format_0xFF0000_18px);
         this.noHeroLb.x = 200 - 20;
         this.noHeroLb.y = 300 - 105;
         this.noHeroLb.visible = false;
         addChild(this.noHeroLb);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         AppFacade.instance.registerMediator(new HireHeroMediator(this));
         this.guildTimeDay = XmlManager.mountain_challengeXml.children().attribute("returnTime");
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         this.noHeroLb.visible = false;
         if(this.tab.selectedIndex == 0)
         {
            this.unionComp.visible = false;
            this.myComp.visible = true;
         }
         else if(this.tab.selectedIndex == 1)
         {
            if(MainData.getInstance().guildData.guild_id == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hireHero.59"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               this.tab.selectedIndex = 0;
               this.changeTabHandler(null);
               return;
            }
            _loc2_ = Number(MainData.getInstance().guildData.join_guild_time);
            _loc3_ = Number(TimeManager.getInstance().getTime());
            _loc4_ = 1000 * 60 * 60 * 24 * this.guildTimeDay;
            _loc5_ = _loc3_ - _loc2_;
            if(_loc5_ < _loc4_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("hireHero.62"),this.guildTimeDay),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               this.tab.selectedIndex = 0;
               this.changeTabHandler(null);
               return;
            }
            this.myComp.visible = false;
            this.unionComp.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO,{
               "index":1,
               "refresh":false
            });
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(HireHeroMediator.NAME);
      }
   }
}

