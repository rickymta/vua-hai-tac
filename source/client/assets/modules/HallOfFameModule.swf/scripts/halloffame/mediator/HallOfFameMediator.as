package halloffame.mediator
{
   import flash.events.MouseEvent;
   import flash.utils.ByteArray;
   import game.core.scene.GameScene;
   import game.data.PirateMediator;
   import game.modules.seeObjectInfo.command.OtherHeroesGroupData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import halloffame.command.HallOfFameCommand;
   import halloffame.proxy.HallOfFameProxy;
   import halloffame.view.HallOfFameMainSecnce;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HallOfFameMediator extends PirateMediator
   {
      
      public static const NAME:String = "halloffame.mediator.HallOfFameMediator";
      
      private var isFirstSend:Boolean = true;
      
      public function HallOfFameMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.hallOfFameSence().showHandler = this.showHandler;
         this.hallOfFameSence().backBtn.addEventListener(MouseEvent.CLICK,this.backPeakHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_TOGET_HALLOFFAMEINFO,{
            "typeId":1,
            "pageNum":1
         });
      }
      
      public function hallOfFameSence() : HallOfFameMainSecnce
      {
         return this.viewComponent as HallOfFameMainSecnce;
      }
      
      private function backPeakHandler(param1:MouseEvent) : void
      {
         GameScene.closeScene(GameScene.HALLOFFAMEMAINSENCE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var ObjClone:Function;
         var obj:Object = null;
         var type:int = 0;
         var curPage:int = 0;
         var heroesGroupData:OtherHeroesGroupData = null;
         var heroObj:Object = null;
         var heroInfoArr:Array = null;
         var heroshowinfoObj:Object = null;
         var curHtid:int = 0;
         var curName:String = null;
         var nameStr:String = null;
         var imgDress:int = 0;
         var showInfo:Object = null;
         var otherObj:Object = null;
         var seeUserParams:ModuleParams = null;
         var t:int = 0;
         var curHid:int = 0;
         var notification:INotification = param1;
         obj = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               this.hallOfFameSence().stageResize();
               break;
            case NoticeConst.SC_TOGET_HALLOFFAMEINFO:
               type = int(obj.typeId);
               curPage = int(obj.pageNum);
               if(type == 1)
               {
                  if(this.isFirstSend)
                  {
                     sendNotification(NoticeConst.CS_TOGET_HALLOFFAMEINFO,{
                        "typeId":2,
                        "pageNum":1
                     });
                     this.isFirstSend = false;
                  }
                  this.hallOfFameSence().hallOfFameGroup.setData(obj.data.rankinfo,curPage,obj.data.allpage);
               }
               else if(type == 2)
               {
                  this.hallOfFameSence().rankListComp.showView(obj.data.rankinfo,curPage,obj.data.allpage);
               }
               break;
            case NoticeConst.SC_HALLOFFAME_DETAILINFO:
               heroesGroupData = new OtherHeroesGroupData();
               heroObj = new Object();
               heroInfoArr = obj.data.heroinfo;
               heroshowinfoObj = obj.data.showinfo;
               curHtid = int(obj.curHtid);
               curName = obj.curName;
               nameStr = "";
               imgDress = int(obj.curDressId);
               showInfo = new Object();
               t = 0;
               while(t < heroInfoArr.length)
               {
                  ObjClone = function(param1:Object):*
                  {
                     var _loc2_:ByteArray = new ByteArray();
                     _loc2_.writeObject(param1);
                     _loc2_.position = 0;
                     return _loc2_.readObject();
                  };
                  heroObj[t] = ObjClone(Object(heroInfoArr[t]).data);
                  curHid = int(Object(heroInfoArr[t]).data.hid);
                  showInfo[curHid] = Object(heroshowinfoObj[curHid]);
                  showInfo.cur_formation = heroshowinfoObj.cur_formation;
                  showInfo.cur_formation_lv = heroshowinfoObj.cur_formation_lv;
                  heroObj[t].curHp = heroInfoArr[t].data.currHp;
                  if(heroInfoArr[t].data.htid == curHtid)
                  {
                     nameStr = curName;
                  }
                  t++;
               }
               heroesGroupData.setData(heroObj,nameStr,0,showInfo.reburthnum,0,imgDress,0,showInfo,true);
               otherObj = new Object();
               otherObj.userHeros = heroesGroupData;
               otherObj.hireHero = true;
               seeUserParams = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,otherObj,true,true);
               sendNotification(NoticeConst.HANDLE_MODULE,seeUserParams);
         }
      }
      
      private function reDataArr(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            _loc2_.push(param1[_loc3_]);
         }
         return _loc2_;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_TOGET_HALLOFFAMEINFO,NoticeConst.SC_HALLOFFAME_DETAILINFO];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_TOGET_HALLOFFAMEINFO,HallOfFameCommand);
         facade.registerCommand(NoticeConst.CS_HALLOFFAME_DETAILINFO,HallOfFameCommand);
         facade.registerProxy(new HallOfFameProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(HallOfFameProxy.NAME);
         facade.removeCommand(NoticeConst.CS_TOGET_HALLOFFAMEINFO);
         facade.removeCommand(NoticeConst.CS_HALLOFFAME_DETAILINFO);
         super.onRemove();
      }
   }
}

