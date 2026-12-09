package format.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import format.command.ExpeditionWordFormatCommand;
   import format.proxy.ExpeditionWordFormatProxy;
   import format.view.ExpeditionWordWindow;
   import format.view.ReadyHeroComp;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.formation.FormationData;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ExpeditionWordMediator extends PirateMediator
   {
      
      public static const NAME:String = "ExpeditionWordMediator";
      
      private var _noteBody:Object;
      
      public var formatArr:Object;
      
      public var hids:Array;
      
      public var heros:Dictionary;
      
      private var isDrag:int = 1;
      
      public var isAuto:Boolean = false;
      
      public var autoFormation:Object;
      
      public function ExpeditionWordMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.comp().showHander = this.showHandler;
         this.comp().formationComp.startBtn.addEventListener(MouseEvent.CLICK,this.startPKHandler);
         this.comp().readyHeroComp.addEventListener(ReadyHeroComp.CHANGEHEROEVENT,this.changeHeroHanlder);
         this.comp().readyHeroComp.addEventListener(ReadyHeroComp.CHANGAUTOFORMATION,this.changeFormationHanlder);
         this.comp().readyHeroComp.addEventListener(ReadyHeroComp.DELCHANGAUTOFORMATION,this.delChangeFormationHanlder);
      }
      
      private function startPKHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(this.isAuto)
         {
            PopUpCenter.confirmWin(Globalization.getString("expeditionWorld.128"),function okFun():void
            {
               sendNotification(NoticeConst.CS_STARTNEWEXPEDITIONWORD,isAuto);
            },null,0,true);
         }
         else
         {
            PopUpCenter.confirmWin(Globalization.getString("expeditionWorld.71"),function okFun():void
            {
               sendNotification(NoticeConst.CS_STARTNEWEXPEDITIONWORD,isAuto);
            },null,0,true);
         }
      }
      
      private function delChangeFormationHanlder(param1:Event) : void
      {
         var _loc7_:uint = 0;
         var _loc8_:HeroDetailData = null;
         this.isAuto = false;
         this.comp().heroList.setData(MainData.getInstance().groupData.list);
         var _loc2_:Array = MainData.getInstance().groupData.list;
         var _loc3_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         var _loc4_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
         var _loc5_:int = int(_loc4_.heroList.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = uint(_loc4_.heroList[_loc6_]);
            _loc8_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc7_);
            if(_loc8_)
            {
               _loc3_.push(_loc8_);
               this.comp().heroList.addIcon(_loc7_);
            }
            _loc6_++;
         }
         this.comp().readyHeroComp.updateReadyHero(_loc3_,true);
         this.comp().heroList.updateEnable(true);
         this.comp().readyHeroComp.setDragable(true);
         this.comp().formationComp.updateDragable(false);
         this.comp().formationComp.startBtn.visible = false;
      }
      
      private function changeFormationHanlder(param1:Event) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:HeroDetailData = null;
         this.isAuto = true;
         this.comp().heroList.setData(MainData.getInstance().groupData.list);
         var _loc2_:Array = MainData.getInstance().groupData.list;
         var _loc3_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         this.autoFormation = this.comp().readyHeroComp.auto_formation;
         var _loc4_:int = 0;
         while(_loc4_ < 9)
         {
            if(this.autoFormation[_loc4_])
            {
               _loc5_ = uint(this.autoFormation[_loc4_]);
               _loc6_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc5_);
               if(_loc6_)
               {
                  _loc3_.push(_loc6_);
                  this.comp().heroList.addIcon(_loc5_);
               }
            }
            _loc4_++;
         }
         this.comp().readyHeroComp.updateReadyHero(_loc3_,true);
         this.comp().readyHeroComp.changeFormation();
      }
      
      private function changeHeroHanlder(param1:Event) : void
      {
         this.isAuto = false;
         this.comp().heroList.updateEnable(true);
         this.comp().readyHeroComp.setDragable(true);
         this.comp().formationComp.updateDragable(false);
         this.comp().formationComp.startBtn.visible = false;
      }
      
      public function showHandler(param1:Object) : void
      {
         var _loc2_:Vector.<HeroDetailData> = null;
         var _loc3_:FormationData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc7_:HeroDetailData = null;
         this.isDrag = int(param1);
         this.comp().heroList.setData(MainData.getInstance().groupData.list);
         if(int(param1) == 2)
         {
            sendNotification(NoticeConst.CS_GETWORLDFORMATION);
            this.comp().heroList.updateEnable(false);
            this.comp().readyHeroComp._btnFormation.visible = false;
            this.comp().readyHeroComp._changeFormation.visible = false;
            this.comp().readyHeroComp._delFormation.visible = false;
            this.comp().formationComp.startBtn.visible = false;
            this.comp().formationComp.updateDragable(true);
         }
         else
         {
            if(param1.hasOwnProperty("auto_formation"))
            {
               this.comp().readyHeroComp.auto_formation = param1.auto_formation;
            }
            _loc2_ = new Vector.<HeroDetailData>();
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
            _loc4_ = int(_loc3_.heroList.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = uint(_loc3_.heroList[_loc5_]);
               _loc7_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc6_);
               if(_loc7_)
               {
                  _loc2_.push(_loc7_);
                  this.comp().heroList.addIcon(_loc6_);
               }
               _loc5_++;
            }
            this.comp().readyHeroComp.updateReadyHero(_loc2_,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_EXPEDITIONWORDCHANGEHERO,NoticeConst.SC_EXPTEDITIONWORDFORMAT,NoticeConst.CS_CHANGEHEROHANDLER,NoticeConst.SC_CHANGFORMATHEROS,NoticeConst.SC_GETWORLDFORMATION];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Vector.<HeroDetailData> = null;
         var _loc3_:* = undefined;
         var _loc4_:HeroDetailData = null;
         this._noteBody = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_EXPEDITIONWORDCHANGEHERO:
               if(this._noteBody[0])
               {
                  this.comp().heroList.addIcon((this._noteBody[1] as HeroData).hid);
               }
               else
               {
                  this.comp().heroList.deleteIcon((this._noteBody[1] as HeroData).hid);
               }
               break;
            case NoticeConst.SC_EXPTEDITIONWORDFORMAT:
               this.heros = this._noteBody.heros;
               this.comp().heroList.updateEnable(false);
               this.comp().readyHeroComp.setDragable(false);
               this.comp().formationComp.startBtn.visible = true;
               this.comp().formationComp.updateDragable(true);
               if(this.isAuto)
               {
                  this.formatArr = this.autoFormation;
                  this.comp().formationComp.updateData(this.autoFormation,this.heros,true);
               }
               else
               {
                  this.formatArr = this._noteBody.hids;
                  this.hids = this._noteBody.hids;
                  this.comp().formationComp.updateData(this.hids,this.heros,true);
               }
               break;
            case NoticeConst.CS_CHANGEHEROHANDLER:
               this.formatArr[this._noteBody[1]] = this._noteBody[2];
               this.formatArr[this._noteBody[3]] = this._noteBody[0];
               sendNotification(NoticeConst.CS_CHANGFORMATHEROS,this.formatArr);
               break;
            case NoticeConst.SC_CHANGFORMATHEROS:
               this.comp().formationComp.updateData(this._noteBody,this.heros,true);
               break;
            case NoticeConst.SC_GETWORLDFORMATION:
               this.formatArr = this._noteBody.format;
               this.heros = this._noteBody.heros;
               this.comp().formationComp.updateData(this._noteBody.format,this._noteBody.heros,true);
               _loc2_ = new Vector.<HeroDetailData>();
               for(_loc3_ in this._noteBody.format)
               {
                  _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(this._noteBody.format[_loc3_]);
                  _loc2_.push(_loc4_);
               }
               this.comp().readyHeroComp.updateReadyHero(_loc2_,true);
               if(this.isDrag == 2)
               {
                  this.comp().readyHeroComp.setDragable(false);
               }
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ExpeditionWordFormatProxy());
         facade.registerCommand(NoticeConst.CS_EXPEDITIONWORDFORMAT,ExpeditionWordFormatCommand);
         facade.registerCommand(NoticeConst.CS_CHANGFORMATHEROS,ExpeditionWordFormatCommand);
         facade.registerCommand(NoticeConst.CS_STARTNEWEXPEDITIONWORD,ExpeditionWordFormatCommand);
         facade.registerCommand(NoticeConst.CS_GETWORLDFORMATION,ExpeditionWordFormatCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(ExpeditionWordFormatProxy.NAME);
         facade.removeCommand(NoticeConst.CS_EXPEDITIONWORDFORMAT);
         facade.removeCommand(NoticeConst.CS_CHANGFORMATHEROS);
         facade.removeCommand(NoticeConst.CS_GETWORLDFORMATION);
      }
      
      public function comp() : ExpeditionWordWindow
      {
         return this.viewComponent as ExpeditionWordWindow;
      }
   }
}

