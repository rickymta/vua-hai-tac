package tavern.mvc.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   import mx.utils.StringUtil;
   import tavern.mvc.events.SelectedHeroEvent;
   import tavern.mvc.mc.HeroPanelMC;
   import util.Globalization;
   
   public class HeroPanel extends UISprite
   {
      
      public static const LEAVE_TEAM:String = "leaveTeam";
      
      private var space:int = 3;
      
      private var selectedHero:HeroDetailData;
      
      private var currentMC:String = "";
      
      private const PAGENUM:int = 10;
      
      private var heroMC:HeroPanelMC;
      
      private var data:Array;
      
      public function HeroPanel()
      {
         super();
         this.heroMC = new HeroPanelMC();
         addChild(this.heroMC);
         this.heroMC.leave_btn.enabled = false;
         this.heroMC.leave_btn.addEventListener(MouseEvent.CLICK,this.leaveTeam_Handler);
         this.heroMC.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:PersonSlot = null;
         this.heroMC.heroList.dispose();
         var _loc2_:int = int(this.heroMC.pageBtn.currentPage);
         var _loc3_:int = this.PAGENUM * (_loc2_ - 1);
         var _loc4_:int = this.PAGENUM * _loc2_;
         while(_loc3_ < _loc4_)
         {
            if(this.data[_loc3_])
            {
               _loc5_ = new PersonSlot();
               _loc5_.name = "hero_" + HeroData(this.data[_loc3_]).hid;
               _loc5_.setItem(this.data[_loc3_],false);
               _loc5_.setSize(50,50);
               _loc5_.addEventListener(MouseEvent.CLICK,this.clickHero_Handler);
               this.heroMC.heroList.addChild(_loc5_);
               if(Boolean(this.selectedHero) && this.selectedHero.hid == HeroData(this.data[_loc3_]).hid)
               {
                  _loc5_.filters = [FilterLib.glow_inner_0xFF9900];
               }
            }
            _loc3_++;
         }
      }
      
      private function leaveTeam_Handler(param1:MouseEvent) : void
      {
         var okFun:Function = null;
         var event:MouseEvent = param1;
         okFun = function():void
         {
            dispatchEvent(new DataEvent(LEAVE_TEAM,false,false,selectedHero.hid.toString()));
         };
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("tavern.6"),this.selectedHero.name),okFun,null,0,true);
      }
      
      public function setDefaultHero(param1:int) : void
      {
         if(this.heroMC.heroList.getChildByName("hero_" + param1))
         {
            this.heroMC.heroList.getChildByName("hero_" + param1).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      public function setData(param1:Array, param2:int) : void
      {
         this.data = param1;
         this.heroMC.num_txt.text = param1.length + "/" + param2;
         this.heroMC.pageBtn.init(1,Math.ceil(param2 / this.PAGENUM));
         this.changePageHandler(null);
      }
      
      private function clickHero_Handler(param1:MouseEvent) : void
      {
         this.resetGlowFilter();
         this.heroMC.leave_btn.enabled = true;
         this.currentMC = param1.currentTarget.name;
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this.selectedHero = PersonSlot(param1.currentTarget).getData().hero;
         dispatchEvent(new SelectedHeroEvent(SelectedHeroEvent.SELECTED_HERO_CHANGE,this.selectedHero));
      }
      
      public function resetGlowFilter() : void
      {
         if(this.heroMC.heroList.getChildByName(this.currentMC))
         {
            this.heroMC.heroList.getChildByName(this.currentMC).filters = [];
         }
         this.currentMC = "";
         this.heroMC.leave_btn.enabled = false;
      }
      
      public function resetUIboxSpace() : void
      {
         this.heroMC.heroList.lineMaxChildrenNumber = 2;
         this.heroMC.heroList.rowMaxChildrenNumber = 5;
         this.heroMC.heroList.lineSpace = this.space;
         this.heroMC.heroList.rowSpace = this.space;
      }
   }
}

