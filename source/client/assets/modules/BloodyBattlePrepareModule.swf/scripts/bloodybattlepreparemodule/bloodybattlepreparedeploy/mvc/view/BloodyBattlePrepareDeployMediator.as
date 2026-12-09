package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view
{
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.DataProxy;
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.ServiceProxy;
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view.components.BloodyBattlePrepareDeployComp;
   import bloodybattlepreparemodule.utils.GL;
   import bloodybattlepreparemodule.vo.TeamVO;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BloodyBattlePrepareDeployMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view.BloodyBattlePrepareDeployMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function BloodyBattlePrepareDeployMediator(param1:BloodyBattlePrepareDeployComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.comp.showHander = this._show;
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(BloodyBattlePrepareDeployComp.EVENT_DISMISS,this._dismissQuit);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.BLOODY_BATTLE_READY_UPDATE,NoticeConst.BLOODY_BATTLE_IN_FORMATION,NoticeConst.BLOODY_BATTLE_FORMATION_UPDATE,NoticeConst.BLOODY_BATTLE_FORMATION_UPDATE_SC,NoticeConst.BLOODY_BATTLE_LEAVE,NoticeConst.BLOODY_BATTLE_MY_READY_HERO,NoticeConst.BLOODY_BATTLE_ENTER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.BLOODY_BATTLE_READY_UPDATE:
               this.comp.updateReadyHero(this._dataProxy.dataVO.team.members);
               if(!this._dataProxy.dataVO.isLeader && !this.comp.firstOpen && Boolean(this._noteBody[1]))
               {
                  this.comp.closeTip = this._noteBody[0];
               }
               break;
            case NoticeConst.BLOODY_BATTLE_IN_FORMATION:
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
            case NoticeConst.BLOODY_BATTLE_FORMATION_UPDATE:
               this._serviceProxy.formationUpdate(this._noteBody[0],this._noteBody[1],this._noteBody[2],this._noteBody[3]);
               break;
            case NoticeConst.BLOODY_BATTLE_FORMATION_UPDATE_SC:
               this.comp.formationComp.updateData(this._dataProxy.dataVO.formationHids,this._dataProxy.dataVO.formationHero,this._dataProxy.dataVO.isLeader);
               break;
            case NoticeConst.BLOODY_BATTLE_LEAVE:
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
            case NoticeConst.BLOODY_BATTLE_MY_READY_HERO:
               if(this._noteBody[0])
               {
                  this.comp.myHeroComp.addIcon((this._noteBody[1] as HeroData).hid);
               }
               else
               {
                  this.comp.myHeroComp.deleteIcon((this._noteBody[1] as HeroData).hid);
               }
               break;
            case NoticeConst.BLOODY_BATTLE_ENTER:
               this.comp.firstOpen = false;
               if(this.comp.btnEnter)
               {
                  this.comp.btnEnter.visible = false;
               }
               this.comp.close();
               GameScene.enterScene(GameScene.BLOODY_WAR,{"teamId":this._dataProxy.dataVO.team.id});
         }
      }
      
      private function _show(param1:Object) : void
      {
         var _loc2_:Vector.<HeroDetailData> = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:int = 0;
         if(this.comp.firstOpen && Boolean(param1))
         {
            this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
            this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
            this._dataProxy.team(param1 as TeamVO);
            this.comp.myHeroComp.setData(MainData.getInstance().groupData.list);
            _loc2_ = new Vector.<HeroDetailData>();
            _loc3_ = int(this._dataProxy.dataVO.team.lastHids.length);
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               _loc4_ = int(this._dataProxy.dataVO.team.lastHids[_loc6_]);
               _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc4_);
               if(_loc5_)
               {
                  _loc2_[_loc2_.length] = _loc5_;
                  this.comp.myHeroComp.addIcon(_loc4_);
               }
               _loc6_++;
            }
            this.comp.initReadyHero(this._dataProxy.dataVO.team.members,_loc2_);
            this.comp.initBTN(this._dataProxy.dataVO.isLeader,Boolean(this._dataProxy.dataVO.team.members.length > 1));
            this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
            this.comp.addEventListener(BloodyBattlePrepareDeployComp.EVENT_DISMISS,this._dismissQuit);
         }
         this.comp.updateFormation();
      }
      
      private function _dismissQuit(param1:Event) : void
      {
         this._serviceProxy.formationLeave();
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:String = null;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case BloodyBattlePrepareDeployComp.BTN_FORMATION:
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
                     case BloodyBattlePrepareDeployComp.BTN_READY:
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
                           this._serviceProxy.ready(this._dataProxy.dataVO.myReadyHerosHid);
                        }
                        break;
                     case BloodyBattlePrepareDeployComp.BTN_CANCEL_READY:
                        this._serviceProxy.cancelReady();
                        break;
                     case BloodyBattlePrepareDeployComp.BTN_CHANGE_HERO:
                        this._serviceProxy.change();
                        break;
                     case BloodyBattlePrepareDeployComp.BTN_ENTER:
                        this._serviceProxy.enter();
                  }
            }
         }
      }
      
      public function get comp() : BloodyBattlePrepareDeployComp
      {
         return viewComponent as BloodyBattlePrepareDeployComp;
      }
   }
}

