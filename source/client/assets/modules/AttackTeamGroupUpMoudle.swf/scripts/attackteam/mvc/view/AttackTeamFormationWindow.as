package attackteam.mvc.view
{
   import attackteam.mvc.mediator.AttackTeamFormationMediator;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.PersonSlot;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class AttackTeamFormationWindow extends PopUpWindow
   {
      
      public static const NAME:String = "AttackTeamFormationWindow";
      
      private static const PAGE_NUM:int = 10;
      
      public var attackTeam:AttackTeamWindow;
      
      public var formationGroupContainer:FormationGroupContainer;
      
      public var attackPartner:AttackPartner;
      
      private var _partners:Array;
      
      private var _partnerDatas:Array;
      
      private var currentPane:int;
      
      private var pagePerNum:int = 10;
      
      private var currentPage:int = 1;
      
      private var arrTeam:Object = [];
      
      private var positionId:int;
      
      private var reminderBoo:Boolean = true;
      
      private var teamInfo:Array = [];
      
      public function AttackTeamFormationWindow()
      {
         super(681,532);
         this.isLive = true;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(652,488);
         _loc1_.y = -12;
         pane.addChild(_loc1_);
         setTitleImageData(UIManager.getUISkin("teamTitle").bitmapData);
         pane.x = 15;
         pane.y += 6;
         this.attackTeam = new AttackTeamWindow();
         this.attackTeam.x = 12;
         pane.addChild(this.attackTeam);
         this.attackTeam.addEventListener("CHANGEFORMATION",this.changeHandler);
         this.attackTeam.addEventListener("CHANGTEAMFORMATION",this.changTeamHandler);
         this.attackTeam.saveBtn.addEventListener(MouseEvent.CLICK,this.attackTeamSaveHandler);
         this.formationGroupContainer = new FormationGroupContainer();
         this.formationGroupContainer.x = 380;
         pane.addChild(this.formationGroupContainer);
         this._partners = new Array();
         this._partnerDatas = new Array();
         this.attackPartner = new AttackPartner();
         this.attackPartner.x = 12;
         this.attackPartner.y = 250;
         pane.addChild(this.attackPartner);
         this.attackPartner.pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         AppFacade.instance.registerMediator(new AttackTeamFormationMediator(this));
      }
      
      private function changTeamHandler(param1:BaseEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this.teamInfo = param1.data[0];
         var _loc2_:int = int(param1.data[2]);
         var _loc3_:int = param1.data[4] + 1;
         for(_loc4_ in this.arrTeam)
         {
            if(param1.data[1] != 0)
            {
               _loc5_ = int(this.arrTeam[_loc4_].indexOf(int(param1.data[1])));
               if(_loc5_ != -1)
               {
                  this.arrTeam[_loc4_][_loc5_] = 0;
                  break;
               }
            }
         }
         for(_loc4_ in this.arrTeam)
         {
            if(param1.data[3] != 0)
            {
               _loc5_ = int(this.arrTeam[_loc4_].indexOf(int(param1.data[3])));
               if(_loc5_ != -1)
               {
                  this.arrTeam[_loc4_][_loc5_] = 0;
                  break;
               }
            }
         }
         if(Boolean(param1.data[4]) || param1.data[4] == 0)
         {
            _loc6_ = 0;
            while(_loc6_ < this.arrTeam[_loc2_].length)
            {
               if(this.arrTeam[_loc2_][_loc6_] == 0)
               {
                  this.arrTeam[_loc2_][_loc6_] = int(param1.data[1]);
                  break;
               }
               _loc6_++;
            }
            if(_loc3_ > 0 && _loc3_ < 6)
            {
               _loc6_ = 0;
               while(_loc6_ < this.arrTeam[_loc3_].length)
               {
                  if(this.arrTeam[_loc3_][_loc6_] == 0)
                  {
                     this.arrTeam[_loc3_][_loc6_] = int(param1.data[3]);
                     break;
                  }
                  _loc6_++;
               }
            }
         }
         if(this.arrTeam)
         {
            this.reminderBoo = false;
            this.formationGroupContainer.setFormatData(this.arrTeam[param1.data[2]],param1.data[2]);
         }
         this.setHeroData(this._partnerDatas);
      }
      
      private function changeHandler(param1:BaseEvent) : void
      {
         this.formationGroupContainer.setFormatData(param1.data.format as Array,param1.data.num);
      }
      
      private function attackTeamSaveHandler(param1:MouseEvent) : void
      {
         var _loc2_:XML = null;
         if(this.positionId == 1)
         {
            this.attackTeam.saveBtn.enabled = true;
            this.attackTeam.timesTxt.visible = false;
         }
         else
         {
            _loc2_ = XmlManager.boatBattle.children()[0];
            this.attackTeam.saveBtn.enabled = false;
            this.attackTeam.start(_loc2_.@formationCd * 1000);
            this.attackTeam.timesTxt.visible = true;
         }
         if(this.compareArr() == 2)
         {
            this.reminderBoo = true;
            AppFacade.instance.sendNotification(NoticeConst.CS_ATTACKSAVETEAMFORMAT,[this.arrTeam,this.positionId]);
            return;
         }
         if(this.compareArr() == 3)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("AttackTeamGroupUpMoudle.22"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      public function compareArr() : int
      {
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < this.teamInfo.length)
         {
            _loc5_ = 0;
            while(_loc5_ < this.teamInfo[_loc3_].length)
            {
               if(Boolean(this.teamInfo[_loc3_][_loc5_]) && this.teamInfo[_loc3_][_loc5_] != 0)
               {
                  _loc1_.push(this.teamInfo[_loc3_][_loc5_]);
               }
               _loc5_++;
            }
            _loc3_++;
         }
         for(_loc4_ in this.arrTeam)
         {
            _loc6_ = 0;
            while(_loc6_ < this.arrTeam[_loc4_].length)
            {
               if(Boolean(this.arrTeam[_loc4_][_loc6_]) && this.arrTeam[_loc4_][_loc6_] != 0)
               {
                  _loc2_.push(this.arrTeam[_loc4_][_loc6_]);
               }
               _loc6_++;
            }
         }
         if(_loc1_.length == 0)
         {
            return 1;
         }
         if(_loc1_.length == _loc2_.length)
         {
            return 2;
         }
         return 3;
      }
      
      override public function show(param1:Object) : void
      {
         this.positionId = int(param1);
         this.formationGroupContainer.setUI();
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:PartnerMC = null;
         var _loc8_:HeroDetailData = null;
         this.attackPartner.heroList.dispose();
         this.currentPage = param1.currentPage;
         var _loc2_:int = PAGE_NUM;
         var _loc3_:int = (this.currentPage - 1) * _loc2_;
         var _loc4_:int = _loc3_;
         var _loc5_:int = this.currentPage * _loc2_;
         while(_loc3_ < _loc5_)
         {
            _loc6_ = _loc3_ - (this.currentPage - 1) * _loc2_;
            _loc7_ = new PartnerMC();
            _loc7_.visible = true;
            _loc7_.lbl.visible = false;
            if(this._partnerDatas[_loc3_])
            {
               _loc8_ = HeroDetailData(this._partnerDatas[_loc3_]);
               this.freshHeroData(_loc7_,_loc8_,_loc8_.name);
               _loc7_.txt_name.textColor = HeroDataUtil.indexHeroNameColor(_loc8_.htid);
               _loc7_.id = _loc8_.htid;
               _loc7_.addEventListener(MouseEvent.CLICK,this.clickPartner_Handler);
               this.attackPartner.heroList.addChild(_loc7_);
            }
            _loc3_++;
         }
      }
      
      private function freshHeroData(param1:PartnerMC, param2:HeroDetailData, param3:String) : void
      {
         param1.visible = true;
         PersonSlot(param1.icon).setItem(param2,true,true,true);
         param1.txt_name.text = param3;
         if(this.isExitFormat(param2.htid))
         {
            param1.battleUI.visible = true;
         }
         else
         {
            param1.battleUI.visible = false;
         }
      }
      
      private function isExitFormat(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         for(_loc3_ in this.arrTeam)
         {
            _loc2_ = int(this.arrTeam[_loc3_].indexOf(param1));
            if(_loc2_ != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      private function clickPartner_Handler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_heroInfoModule,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = param1.currentTarget.id;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      override public function close() : void
      {
         if(this.reminderBoo)
         {
            super.close();
         }
         else
         {
            PopUpCenter.confirmWin(Globalization.getString("AttackTeamGroupUpMoudle.23"),this.okHandler,null,0,true);
         }
      }
      
      public function okHandler() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(AttackTeamFormationMediator.NAME);
      }
      
      public function setData(param1:Object, param2:int = 0) : void
      {
         this.arrTeam = param1;
         this.attackTeam.setTeamData(param1);
         if(Boolean(param1) && param2 == 0)
         {
            this.formationGroupContainer.setFormatData(param1[1],1);
         }
         this.teamInfo = this.attackTeam.teamFormatArr;
         if(this.positionId == 2)
         {
            if(this.attackTeam.realTimer.totalTime - this.attackTeam.realTimer.pastTime > 0)
            {
               this.attackTeam.saveBtn.enabled = false;
               this.attackTeam.start(this.attackTeam.realTimer.totalTime - this.attackTeam.realTimer.pastTime);
               this.attackTeam.timesTxt.visible = true;
            }
         }
         var _loc3_:Array = MainData.getInstance().tavernData.recruitHerosList.slice();
         var _loc4_:Array = MainData.getInstance().groupData.list;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_].htid < 11001 || _loc4_[_loc5_].htid > 11006)
            {
               _loc3_.unshift(_loc4_[_loc5_]);
            }
            _loc5_++;
         }
         this.setHeroData(_loc3_);
      }
      
      public function canHeroFormat(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:XMLList = XmlManager.getXml("boatBattle_heroesId").children();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length())
         {
            _loc2_.push(int(_loc4_[_loc5_].@id1));
            _loc5_++;
         }
         var _loc6_:int = 0;
         while(_loc6_ < param1.length)
         {
            if(_loc2_.indexOf(HeroDetailData(param1[_loc6_]).htid) != -1)
            {
               _loc3_.push(param1[_loc6_]);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function setHeroData(param1:Array) : void
      {
         this._partnerDatas = this.canHeroFormat(param1);
         this.currentPane = 1;
         var _loc2_:int = Math.ceil(this._partnerDatas.length / this.pagePerNum);
         if(this.currentPage == 0)
         {
            this.currentPage = 1;
         }
         this.attackPartner.pageNavigator_btn.init(this.currentPage,_loc2_);
         this.changePage_Handler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this.currentPage));
      }
   }
}

