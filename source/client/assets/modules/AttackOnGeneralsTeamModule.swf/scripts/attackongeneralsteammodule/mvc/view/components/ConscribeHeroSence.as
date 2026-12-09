package attackongeneralsteammodule.mvc.view.components
{
   import attackongeneralsteammodule.mvc.model.DataProxy;
   import attackongeneralsteammodule.mvc.view.ConscribeHeroSenceMediator;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import util.Globalization;
   
   public class ConscribeHeroSence extends UISprite
   {
      
      private var uiBg:UISkin;
      
      private var closeBtn:Button;
      
      private var attackTitle:UISkin;
      
      private var btnViewReword:ImgButton;
      
      public var contentPane:AttackHerosGroupPanel;
      
      public var heroInfoPane:AttackHeroInfoPanel;
      
      public var personPane:PersonModel;
      
      public var dataProxy:DataProxy;
      
      public var activeBtn:ImgButton;
      
      public var activeYetBtn:UISkin;
      
      public var htid:int;
      
      public function ConscribeHeroSence()
      {
         super();
         this.closeBtn = new Button("",null,120,UIManager.getMultiUISkin("returnConscrihero"));
         addChild(this.closeBtn);
         this.closeBtn.addEventListener(MouseEvent.CLICK,this.onLevel);
         this.btnViewReword = new Button("",null,120,UIManager.getMultiUISkin("AttackOnGeneralsTeamBTN1"));
         addChild(this.btnViewReword);
         this.btnViewReword.addEventListener(MouseEvent.CLICK,this.battlelogClick);
         this.personPane = new PersonModel();
         addChild(this.personPane);
         this.personPane.addEventListener("show_hero_data",this.showHeroHandler);
         this.activeBtn = new ImgButton(UIManager.getMultiUISkin("conscribeHeroActive"));
         this.activeBtn.enabled = false;
         addChild(this.activeBtn);
         this.activeBtn.addEventListener(MouseEvent.CLICK,this.activeHandler);
         this.activeYetBtn = UIManager.getUISkin("conscribeHeroActiveYet");
         this.activeYetBtn.visible = false;
         addChild(this.activeYetBtn);
         this.contentPane = new AttackHerosGroupPanel();
         this.addChild(this.contentPane);
         this.contentPane.addEventListener("SHOWHEROINFO",this.showHeroInfo);
         this.heroInfoPane = new AttackHeroInfoPanel();
         addChild(this.heroInfoPane);
         AppFacade.instance.registerMediator(new ConscribeHeroSenceMediator(this));
      }
      
      private function showHeroHandler(param1:BaseEvent) : void
      {
         var xml:XML = null;
         var event:BaseEvent = param1;
         this.htid = event.data.htid;
         xml = XmlManager.boatBattle_recruit.children().(@htid == event.data.htid)[0];
         this.heroInfoPane.setInfo(HeroDetailData(event.data),this.checkHero(HeroDetailData(event.data)));
         this.personPane.personModel.refresh(event.data.htid,1);
         this.detectionHero(event.data.htid);
         if(this.checkHero(HeroDetailData(event.data)) == 1)
         {
            this.personPane.needIntegral.text = "??";
         }
         else
         {
            this.personPane.needIntegral.text = String(xml.@needScore);
         }
         this.contentPane.addEffect(event.data.htid);
      }
      
      private function activeHandler(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var event:MouseEvent = param1;
         xml = XmlManager.boatBattle_recruit.children().(@htid == htid)[0];
         if(this.dataProxy.dataVO.totalScore < xml.@needScore)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_ATTACKGETHERO,this.htid);
      }
      
      private function showHeroInfo(param1:BaseEvent) : void
      {
         var xml:XML;
         var arr:Array = null;
         var currentMC:int = 0;
         var i:int = 0;
         var event:BaseEvent = param1;
         this.htid = event.data.data.htid;
         arr = this.contHeroNum();
         currentMC = 0;
         i = 0;
         while(i < arr.length)
         {
            if(arr[i].htid == event.data.data.htid)
            {
               currentMC = i + 1;
               break;
            }
            i++;
         }
         this.personPane.setHeroData(arr,currentMC);
         xml = XmlManager.boatBattle_recruit.children().(@htid == event.data.data.htid)[0];
         this.heroInfoPane.setInfo(HeroDetailData(event.data.data),event.data.type);
         this.personPane.personModel.refresh(event.data.data.htid,1);
         this.detectionHero(event.data.data.htid);
         if(event.data.type == 1)
         {
            this.personPane.needIntegral.text = "??";
         }
         else
         {
            this.personPane.needIntegral.text = String(xml.@needScore);
         }
      }
      
      public function checkHero(param1:HeroDetailData) : int
      {
         var _loc2_:Array = this.contHeroNum();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_.length)
         {
            if(_loc2_[_loc5_].htid == param1.htid)
            {
               _loc4_ = _loc5_;
               break;
            }
            _loc5_++;
         }
         if(_loc4_ != 0)
         {
            if(this.contentPane.testData(_loc2_[_loc4_]))
            {
               _loc3_ = 0;
            }
            else if(!this.contentPane.testData(_loc2_[_loc4_ - 1]))
            {
               _loc3_ = 1;
            }
            else
            {
               _loc3_ = 0;
            }
         }
         return _loc3_;
      }
      
      public function showScence() : void
      {
         var heroArr:Array = null;
         var xml:XML = null;
         heroArr = this.contHeroNum();
         xml = XmlManager.boatBattle_recruit.children().(@htid == heroArr[0].htid)[0];
         this.contentPane.setHeroData(heroArr);
         this.heroInfoPane.setInfo(heroArr[0],0);
         this.personPane.needIntegral.text = String(xml.@needScore);
         this.personPane.personModel.refresh(heroArr[0].htid,1);
         this.personPane.setHeroData(heroArr);
         this.detectionHero(heroArr[0].htid);
         this.htid = heroArr[0].htid;
         this.layout();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ConscribeHeroSenceMediator.NAME);
      }
      
      public function detectionHero(param1:int) : void
      {
         var xml:XML = null;
         var xmlData:XML = null;
         var xmlHero:XML = null;
         var afterHitd:int = 0;
         var htid:int = param1;
         xml = XmlManager.soulTransferConfig.children().(@needHeroTid == htid)[0];
         xmlData = XmlManager.boatBattle_recruit.children().(@htid == htid)[0];
         xmlHero = XmlManager.boatBattle_recruit.children().(@htid == htid)[0];
         this.dataProxy = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
         if(xml)
         {
            afterHitd = int(xml.@afterTransferTid);
         }
         else
         {
            afterHitd = htid;
         }
         if(Boolean(MainData.getInstance().tavernData.hasHero(htid)) || Boolean(MainData.getInstance().tavernData.hasHero(afterHitd)) || Boolean(MainData.getInstance().groupData.hasHeroByHtid(htid)) || Boolean(MainData.getInstance().groupData.hasHeroByHtid(afterHitd)))
         {
            this.activeBtn.enabled = false;
            this.activeBtn.visible = false;
            this.activeYetBtn.visible = true;
         }
         else if(this.dataProxy.dataVO.totalScore < xmlHero.@needScore)
         {
            this.activeBtn.enabled = false;
            this.activeBtn.visible = true;
            this.activeYetBtn.visible = false;
         }
         else
         {
            this.activeBtn.visible = true;
            this.activeYetBtn.visible = false;
            this.activeBtn.enabled = true;
         }
      }
      
      public function setBtnState() : void
      {
         this.activeBtn.enabled = false;
         this.activeBtn.visible = false;
         this.activeYetBtn.visible = true;
         this.contentPane.setHeroData(this.contHeroNum());
      }
      
      private function contHeroNum() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:XMLList = XmlManager.boatBattle_recruit.children();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length())
         {
            _loc4_ = int(_loc2_[_loc3_].@htid);
            if(MainData.getInstance().tavernData.hasHero(_loc4_))
            {
               _loc1_.push(MainData.getInstance().tavernData.getHeroInfo(_loc4_));
            }
            else if(MainData.getInstance().groupData.hasHeroByHtid(_loc4_))
            {
               _loc1_.push(MainData.getInstance().groupData.indexHeroByHtid(_loc4_));
            }
            else
            {
               _loc1_.push(new HeroDetailData({"htid":_loc4_}));
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function battlelogClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ATTACKGETPRIZEWIN,ModuleParams.act_Open,null,true,true));
      }
      
      public function layout() : void
      {
         this.closeBtn.x = Core.stgW - 30 - this.closeBtn.width;
         this.closeBtn.y = 20;
         this.btnViewReword.x = this.closeBtn.x - 30 - this.closeBtn.width;
         this.btnViewReword.y = this.closeBtn.y + 4;
         this.personPane.x = 410 / 1260 * Core.stgW;
         this.personPane.y = 200 / 660 * Core.stgH;
         this.contentPane.x = 921 / 1260 * Core.stgW;
         this.contentPane.y = 95 / 660 * Core.stgH;
         this.activeBtn.x = 705 / 1260 * Core.stgW;
         this.activeBtn.y = 340 / 660 * Core.stgH;
         this.activeYetBtn.x = 705 / 1260 * Core.stgW;
         this.activeYetBtn.y = 340 / 660 * Core.stgH;
         this.heroInfoPane.x = 215 / 1260 * Core.stgW;
         this.heroInfoPane.y = 460 / 660 * Core.stgH;
      }
      
      private function onLevel(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SWITCH_SCENCE_INIT);
      }
   }
}

