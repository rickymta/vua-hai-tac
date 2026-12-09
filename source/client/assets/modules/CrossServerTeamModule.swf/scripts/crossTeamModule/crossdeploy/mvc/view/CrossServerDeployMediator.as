package crossTeamModule.crossdeploy.mvc.view
{
   import crossTeamModule.crossdeploy.mvc.model.DataProxy;
   import crossTeamModule.crossdeploy.mvc.model.ServiceProxy;
   import crossTeamModule.crossdeploy.mvc.view.components.CrossServerDeployComp;
   import crossTeamModule.utils.GL;
   import crossTeamModule.vo.TeamVO;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CrossServerDeployMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "crossTeamModule.crossdeploy.mvc.view.CrossServerDeployMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var upFormationArr:Array = [];
      
      public function CrossServerDeployMediator(param1:CrossServerDeployComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().tavernData];
      }
      
      override public function onRegister() : void
      {
         this.comp.showHander = this._show;
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(CrossServerDeployComp.EVENT_DISMISS,this._dismissQuit);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CROSSTEAM_BATTLE_READY_UPDATE,NoticeConst.CROSSTEAM_BATTLE_IN_FORMATION,NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE,NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE_SC,NoticeConst.CROSSTEAM_BATTLE_LEAVE,NoticeConst.CROSS_TEAM_MY_READY_HERO,NoticeConst.CROSSTEAM_BATTLE_ENTER,NoticeConst.CROSSTEAM_UPDATE_FORMATIONARR,NoticeConst.CROSSTEAM_GETTEAMINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.CROSSTEAM_BATTLE_READY_UPDATE:
               if(this.comp.firstOpen)
               {
                  this.comp.updateReadyHero(this._dataProxy.dataVO.team.members);
               }
               else
               {
                  this.comp.updateReadyHero(this._dataProxy.dataVO.team.members,false);
                  this.comp.upBTN(this._dataProxy.dataVO.isLeader);
               }
               if(!this._dataProxy.dataVO.isLeader && !this.comp.firstOpen && Boolean(this._noteBody[1]))
               {
                  this.comp.closeTip = this._noteBody[0];
               }
               break;
            case NoticeConst.CROSSTEAM_BATTLE_IN_FORMATION:
               if(!this.comp.firstOpen)
               {
                  return;
               }
               this.comp.updateFormationState(this._dataProxy.dataVO.isLeader,this._dataProxy.dataVO.inFormation);
               this.comp.formationComp.updateDragable(this._dataProxy.dataVO.inFormation);
               if(this._dataProxy.dataVO.isLeader && !this.comp.firstOpen)
               {
                  if(this._dataProxy.dataVO.inFormation)
                  {
                     this.comp.closeTip = null;
                  }
                  else
                  {
                     this.comp.closeTip = GL.DEPLOY_CLOSE_TIP_2;
                  }
               }
               break;
            case NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE:
               this._serviceProxy.formationUpdate(this._noteBody[0],this._noteBody[1],this._noteBody[2],this._noteBody[3]);
               break;
            case NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE_SC:
               this.comp.formationComp.updateData(this._dataProxy.dataVO.formationHids,this._dataProxy.dataVO.formationHero,this._dataProxy.dataVO.isLeader);
               break;
            case NoticeConst.CROSSTEAM_BATTLE_LEAVE:
               if(this.comp.firstOpen && MainData.getInstance().userData.uname != this._noteBody)
               {
                  PopUpCenter.alertWin(StringUtil.substitute(GL.QUIT,this._noteBody));
               }
               this.comp.closeTip = null;
               this.comp.firstOpen = false;
               this.comp.isLive = false;
               if(this.comp.isShow)
               {
                  this.comp.close();
               }
               else
               {
                  ModuleManager.instance.delContent(this.comp.winName);
                  this.comp.dispose();
               }
               break;
            case NoticeConst.CROSS_TEAM_MY_READY_HERO:
               if(this._noteBody[0])
               {
                  this.comp.myHeroComp.addIcon((this._noteBody[1] as HeroData).hid);
               }
               else
               {
                  this.comp.myHeroComp.deleteIcon((this._noteBody[1] as HeroData).hid);
               }
               break;
            case NoticeConst.CROSSTEAM_BATTLE_ENTER:
               this.comp.firstOpen = false;
               if(this.comp.btnEnter)
               {
                  this.comp.btnEnter.visible = false;
               }
               this.comp.close();
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("crossServerTeam.14"),
                  "textFormat":TextFormatLib.format_0x00FF00_20px_bold
               });
               sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,false);
               MainData.getInstance().teamChallengeData.isJoin = true;
               break;
            case NoticeConst.CROSSTEAM_UPDATE_FORMATIONARR:
               break;
            case NoticeConst.CROSSTEAM_GETTEAMINFO:
               this.comp.firstOpen = false;
               this.getDeployInfo(this._noteBody,false);
         }
      }
      
      private function updateFormationArr(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this._dataProxy.dataVO.formationHids != null)
         {
            _loc3_ = this._dataProxy.dataVO.formationHids.indexOf(param1);
            if(_loc3_ != -1)
            {
               this._dataProxy.dataVO.formationHids[_loc3_] = param2;
               this.upFormationArr = this._dataProxy.dataVO.formationHids.slice();
            }
         }
         if(this._dataProxy.dataVO.team != null && this._dataProxy.dataVO.team.lastHids != null)
         {
            _loc4_ = this._dataProxy.dataVO.team.lastHids.indexOf(param1);
            if(_loc4_ != -1)
            {
               this._dataProxy.dataVO.team.lastHids[_loc4_] = param2;
            }
         }
         this._serviceProxy.ready(this._dataProxy.dataVO.team.lastHids);
      }
      
      private function _show(param1:Object) : void
      {
         if(param1 != null)
         {
            MainData.getInstance().teamChallengeData.isFirstOpen = true;
            if(param1)
            {
               this.getDeployInfo(param1,true);
            }
            this.comp.updateFormation();
         }
         else
         {
            MainData.getInstance().teamChallengeData.isFirstOpen = false;
            this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
            this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
            this._serviceProxy.getdeployInfo();
            this.comp.isLive = false;
         }
      }
      
      private function getDeployInfo(param1:Object, param2:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = null;
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this._dataProxy.team(param1 as TeamVO);
         this.comp.myHeroComp.setData(MainData.getInstance().groupData.list);
         var _loc3_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         var _loc4_:int = int(this._dataProxy.dataVO.team.lastHids.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = int(this._dataProxy.dataVO.team.lastHids[_loc7_]);
            _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc5_);
            if(_loc6_ == null)
            {
               _loc6_ = MainData.getInstance().tavernData.getHeroInfoByHtid(_loc5_);
            }
            if(_loc6_)
            {
               _loc3_[_loc3_.length] = _loc6_;
               this.comp.myHeroComp.addIcon(_loc5_);
            }
            _loc7_++;
         }
         this.comp.initReadyHero(this._dataProxy.dataVO.team.members,_loc3_);
         this.comp.initBTN(this._dataProxy.dataVO.isLeader,Boolean(this._dataProxy.dataVO.team.members.length > 1));
         this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.addEventListener(CrossServerDeployComp.EVENT_DISMISS,this._dismissQuit);
         if(!param2)
         {
            this.comp.upBTN(this._dataProxy.dataVO.isLeader);
         }
      }
      
      private function _dismissQuit(param1:Event) : void
      {
         this._serviceProxy.formationLeave();
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:String = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case CrossServerDeployComp.BTN_FORMATION:
                        _loc3_ = this._dataProxy.checkFormation(this.comp.readyHeroComp[0].slots);
                        if(_loc3_)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":_loc3_,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if(this._dataProxy.dataVO.team.members.length == 1)
                        {
                           this._serviceProxy.ready(this._dataProxy.dataVO.myReadyHerosHid);
                        }
                        else
                        {
                           this._serviceProxy.formation(this._dataProxy.initFormation());
                        }
                        break;
                     case CrossServerDeployComp.BTN_READY:
                        _loc3_ = this._dataProxy.checkReady(this.comp.readyHeroComp[0].slots);
                        if(_loc3_)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":_loc3_,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if(this.comp.firstOpen)
                        {
                           this._serviceProxy.ready(this._dataProxy.dataVO.myReadyHerosHid);
                        }
                        break;
                     case CrossServerDeployComp.BTN_CANCEL_READY:
                        this._serviceProxy.cancelReady();
                        break;
                     case CrossServerDeployComp.BTN_CHANGE_HERO:
                        if(this.comp.firstOpen)
                        {
                           this._serviceProxy.change();
                        }
                        else
                        {
                           if(TimeManager.getInstance().getTime() < MainData.getInstance().teamChallengeData.teamConquestCdTime)
                           {
                              _loc4_ = Number(MainData.getInstance().teamChallengeData.teamConquestCdTime);
                              _loc5_ = Number(TimeManager.getInstance().getTime());
                              _loc6_ = int((_loc4_ - _loc5_) / 1000);
                              _loc7_ = StringUtil.substitute(Globalization.getString("crossServerTeam.18"),_loc6_);
                              AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":_loc7_,
                                 "textFormat":TextFormatLib.format_0xFF0000_12px
                              });
                              return;
                           }
                           _loc3_ = this._dataProxy.checkReady(this.comp.readyHeroComp[0].slots);
                           if(_loc3_)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":_loc3_,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              _loc8_ = [];
                              _loc9_ = 0;
                              while(_loc9_ < 2)
                              {
                                 _loc8_.push(this._dataProxy.dataVO.team.lastHids[_loc9_]);
                                 _loc8_.push(this._dataProxy.dataVO.myReadyHerosHid[_loc9_]);
                                 _loc9_++;
                              }
                              if(_loc8_[0] == _loc8_[1] && _loc8_[2] == _loc8_[3])
                              {
                                 sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                    "text":Globalization.getString("crossServerTeam.15"),
                                    "textFormat":TextFormatLib.format_0x00FF00_14px
                                 });
                                 return;
                              }
                              this._serviceProxy.deployChageHero(_loc8_);
                           }
                        }
                        break;
                     case CrossServerDeployComp.BTN_ENTER:
                        this._serviceProxy.enter();
                  }
            }
         }
      }
      
      private function updataFormatinArr() : Array
      {
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc1_:Array = this._dataProxy.dataVO.formationHids.slice();
         var _loc2_:Array = [];
         var _loc3_:Array = [0,0,0,0,0,0,0,0,0];
         var _loc4_:Array = [0,1,2,3,4,5,6,7,8];
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         var _loc7_:Array = [];
         var _loc8_:Array = [];
         for(_loc9_ in this._dataProxy.dataVO.formationHero)
         {
            _loc2_.push(int(_loc9_));
         }
         _loc10_ = 0;
         while(_loc10_ < _loc1_.length)
         {
            _loc12_ = _loc2_.indexOf(int(_loc1_[_loc10_]));
            if(_loc12_ != -1)
            {
               _loc3_[_loc10_] = _loc1_[_loc10_];
               _loc7_.push(int(_loc10_));
               _loc2_.splice(_loc12_,1);
            }
            else if(_loc1_[_loc10_] != 0)
            {
               _loc5_.push(_loc1_[_loc10_]);
               _loc8_.push(_loc10_);
            }
            else
            {
               _loc6_.push(_loc10_);
            }
            _loc10_++;
         }
         var _loc11_:int = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc3_[_loc8_[_loc11_]] = _loc2_[_loc11_];
            _loc11_++;
         }
         return _loc3_;
      }
      
      public function get comp() : CrossServerDeployComp
      {
         return viewComponent as CrossServerDeployComp;
      }
   }
}

