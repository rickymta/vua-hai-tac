package attackongeneralsteammodule.mvc.view.components
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class AttackHerosGroupPanel extends UISprite
   {
      
      public static const EVENT_ACTIVE:String = "EVENT_ACTIVE";
      
      private var _partners:Array;
      
      private var _partnerDatas:Array;
      
      private var icons:Array;
      
      private var currentPane:int;
      
      private var pagePerNum:int = 9;
      
      private var currentPage:int = 1;
      
      private var currentMC:int;
      
      private var parternArr:Array;
      
      private var selectedHero:HeroDetailData;
      
      public var currentNum:int;
      
      public var groupMC:PartnersMC;
      
      public function AttackHerosGroupPanel()
      {
         super();
         this.groupMC = new PartnersMC();
         addChild(this.groupMC);
         this._partners = new Array();
         this._partnerDatas = new Array();
         this.icons = new Array();
         this.groupMC.pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
      }
      
      private function clickActiveHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(EVENT_ACTIVE,false,false,this.selectedHero.htid.toString()));
      }
      
      private function clickPartner_Handler(param1:MouseEvent) : void
      {
         this.resetGlowFilter();
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this.currentMC = this._partnerDatas.indexOf(param1.currentTarget.data);
         if(this.currentMC != 0)
         {
            if(this.testData(this._partnerDatas[this.currentMC]))
            {
               this.selectedHero = param1.currentTarget.data;
               dispatchEvent(new BaseEvent("SHOWHEROINFO",{
                  "data":param1.currentTarget.data,
                  "type":0
               }));
            }
            else
            {
               this.selectedHero = param1.currentTarget.data;
               if(!this.testData(this._partnerDatas[this.currentMC - 1]))
               {
                  dispatchEvent(new BaseEvent("SHOWHEROINFO",{
                     "data":this.selectedHero,
                     "type":1
                  }));
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AttackTeamGroupUpMoudle.20"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               dispatchEvent(new BaseEvent("SHOWHEROINFO",{
                  "data":this.selectedHero,
                  "type":0
               }));
            }
         }
         else
         {
            this.selectedHero = param1.currentTarget.data;
            dispatchEvent(new BaseEvent("SHOWHEROINFO",{
               "data":param1.currentTarget.data,
               "type":0
            }));
         }
         this.testData(this._partnerDatas[this.currentMC]);
      }
      
      public function resetGlowFilter() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.parternArr.length)
         {
            HerosMC(this.parternArr[_loc1_]).filters = [];
            _loc1_++;
         }
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:HerosMC = null;
         var _loc7_:HeroDetailData = null;
         this.groupMC.heroList.dispose();
         this.parternArr = [];
         this.currentPage = param1.currentPage;
         var _loc2_:int = 9;
         var _loc3_:int = (this.currentPage - 1) * _loc2_;
         var _loc4_:int = this.currentPage * _loc2_;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = _loc3_ - (this.currentPage - 1) * _loc2_;
            _loc6_ = new HerosMC();
            _loc6_.unSetToolTip();
            _loc6_.visible = true;
            _loc6_.lbl.visible = false;
            if(this._partnerDatas[_loc3_])
            {
               _loc7_ = HeroDetailData(this._partnerDatas[_loc3_]);
               this.freshHeroData(_loc6_,_loc7_.htid,_loc7_.name);
               this.groupMC.heroList.addChild(_loc6_);
               _loc6_.data = _loc7_;
               _loc6_.recruitUI.visible = this.testData(_loc7_);
               _loc6_.txt_name.textColor = HeroDataUtil.indexHeroNameColor(_loc7_.htid);
               _loc6_.addEventListener(MouseEvent.CLICK,this.clickPartner_Handler);
               this.parternArr.push(_loc6_);
            }
            _loc3_++;
         }
      }
      
      public function addEffect(param1:int) : void
      {
         this.resetGlowFilter();
         var _loc2_:int = 0;
         while(_loc2_ < this.parternArr.length)
         {
            if(this.parternArr[_loc2_].data.htid == param1)
            {
               this.parternArr[_loc2_].filters = [FilterLib.glow_inner_0xFF9900];
            }
            _loc2_++;
         }
      }
      
      private function freshHeroData(param1:HerosMC, param2:int, param3:String) : void
      {
         param1.visible = true;
         Icon(param1.icon).setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param2)));
         param1.txt_name.text = param3;
      }
      
      public function testData(param1:HeroDetailData, param2:int = 0) : Boolean
      {
         var flag:Boolean = false;
         var xml:XML = null;
         var xmlData:XML = null;
         var afterHitd:int = 0;
         var data:HeroDetailData = param1;
         var id:int = param2;
         flag = false;
         xml = XmlManager.soulTransferConfig.children().(@needHeroTid == data.htid)[0];
         xmlData = XmlManager.boatBattle_recruit.children().(@htid == data.htid)[0];
         if(xml)
         {
            afterHitd = int(xml.@afterTransferTid);
         }
         else
         {
            afterHitd = int(data.htid);
         }
         if(Boolean(MainData.getInstance().tavernData.hasHero(data.htid)) || Boolean(MainData.getInstance().tavernData.hasHero(afterHitd)) || Boolean(MainData.getInstance().groupData.hasHeroByHtid(data.htid)) || Boolean(MainData.getInstance().groupData.hasHeroByHtid(afterHitd)))
         {
            flag = true;
         }
         else
         {
            flag = false;
         }
         return flag;
      }
      
      public function setHeroData(param1:Array, param2:Boolean = false) : void
      {
         this._partnerDatas = param1;
         var _loc3_:int = Math.ceil(param1.length / this.pagePerNum);
         if(this.currentPage == 0)
         {
            this.currentPage = 1;
         }
         if(param2)
         {
            this.currentPage = this.currentPage <= _loc3_ ? this.currentPage : _loc3_;
         }
         else
         {
            this.currentPage = 1;
         }
         this.groupMC.pageNavigator_btn.init(this.currentPage,_loc3_);
         this.changePage_Handler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this.currentPage));
         this.testData(param1[0],0);
      }
   }
}

