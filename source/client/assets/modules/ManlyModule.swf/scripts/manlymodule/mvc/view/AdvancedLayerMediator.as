package manlymodule.mvc.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.formation.FormationData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.XmlManager;
   import game.modules.user.model.AutoLoadSwfAnimationADT;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.model.DataProxy;
   import manlymodule.mvc.model.ServiceProxy;
   import manlymodule.mvc.view.components.AdvancedLayerComp;
   import manlymodule.mvc.view.components.ManlySucWindow;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AdvancedLayerMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "manlymodule.mvc.view.AdvancedLayerMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var manlyHtidArr:Array;
      
      private var curNeedLv:int;
      
      private var curHeroLv:int;
      
      public function AdvancedLayerMediator(param1:AdvancedLayerComp)
      {
         super(NAME,param1);
         this.comp.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:Object = param1;
         this.comp.heroModelId = _loc2_.needHeroTid;
         var _loc3_:* = MainData.getInstance().groupData.indexHeroByHtid(int(_loc2_.needHeroTid));
         if(_loc3_ != null)
         {
            this.curHeroLv = _loc3_.level;
         }
         this.comp.needHeroLvl = int(_loc2_.needHeroLevel);
         this.curNeedLv = int(_loc2_.needHeroLevel);
         this.comp.initModel();
         var _loc4_:Boolean = Boolean(_loc2_.transfered);
         if(_loc4_)
         {
            this.btnEnabel(false);
         }
         else
         {
            this.btnEnabel(true);
         }
      }
      
      private function btnEnabel(param1:Boolean) : void
      {
         this.comp.manlyAdvBtn.mouseChildren = param1;
         this.comp.manlyAdvBtn.mouseEnabled = param1;
         this.comp.manlyAdvBtn.enabled = param1;
         if(param1)
         {
            this.comp.manlyAdvBtn.text = Globalization.getString("ManlyModuleTxt.20");
         }
         else
         {
            this.comp.manlyAdvBtn.text = Globalization.getString("ManlyModuleTxt.21");
         }
      }
      
      private function getHeroHid() : Array
      {
         var _loc1_:int = int(MainData.getInstance().groupData.heroListWithoutRoleHero.length);
         var _loc2_:Array = MainData.getInstance().groupData.heroListWithoutRoleHero;
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc1_)
         {
            _loc3_.push(_loc2_[_loc4_].htid);
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function gettraveHeroArr() : Array
      {
         var _loc1_:int = int(MainData.getInstance().tavernData.recruitHerosList.length);
         var _loc2_:Array = MainData.getInstance().tavernData.recruitHerosList;
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc1_)
         {
            _loc3_.push(_loc2_[_loc4_].htid);
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this.comp.manlyAdvBtn.addEventListener(MouseEvent.CLICK,this.onadvHandler);
      }
      
      private function onadvHandler(param1:MouseEvent) : void
      {
         var model:HeroDetailData;
         var grade:int;
         var afterHtid:int;
         var modelId:int = 0;
         var modelIdArr:Array = null;
         var formationdata:FormationData = null;
         var curLv:int = 0;
         var costStoneStr:String = null;
         var costStoneArr:Array = null;
         var curItemNum:int = 0;
         var itemName:String = null;
         var str:String = null;
         var hid:int = 0;
         var e:MouseEvent = param1;
         if(!this.comp.hasHeroEnable(this.comp.heroModelId))
         {
            modelId = int(HeroDataUtil.indexHeroModelID(this.comp.heroModelId));
            modelIdArr = [];
            modelIdArr = this.modelArr();
            if(modelIdArr.indexOf(modelId) != -1)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("ManlyModuleTxt.11"),
                  "textFormat":TextFormatLib.greenBig_14px
               });
               return;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("ManlyModuleTxt.22"),HeroDataUtil.indexHeroNameBytid(this.comp.advHtid)),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         model = MainData.getInstance().groupData.indexHeroByHtid(this.comp.advHtid);
         grade = 0;
         if(MainData.getInstance().groupData.roleModle.htid != this.comp.heroModelId)
         {
            grade = int(XmlManager.manlyHeroXML.children().(@needHeroTid == comp.advHtid).attribute("needDomineerlevel"));
            formationdata = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
            if(formationdata.hasHeroByID(model.hid))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("ManlyModuleTxt.29"),HeroDataUtil.indexHeroNameBytid(this.comp.advHtid)),
                  "textFormat":TextFormatLib.greenBig_14px
               });
               return;
            }
         }
         else
         {
            curLv = MainData.getInstance().groupData.roleModle.territoryLv + 1;
            if(curLv > XmlManager.domineerLeaderXml.children().length())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("manlyRoleHero.12"),
                  "textFormat":TextFormatLib.greenBig_14px
               });
               return;
            }
            grade = int(XmlManager.domineerLeaderXml.children().(@id == curLv).attribute("needDomineerlevel"));
            costStoneStr = XmlManager.domineerLeaderXml.children().(@id == curLv).attribute("costStone");
            costStoneArr = [];
            costStoneArr = costStoneStr.split("|");
            curItemNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(int(costStoneArr[0])));
            itemName = XmlManager.itemsConf.children().item.(@id == int(costStoneArr[0])).attribute("name");
            if(int(costStoneArr[1]) > curItemNum)
            {
               str = StringUtil.substitute(Globalization.getString("manlyRoleHero.1"),itemName,int(costStoneArr[1]));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":str,
                  "textFormat":TextFormatLib.greenBig_14px
               });
               return;
            }
         }
         if(this.comp.hakiGrade < grade)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ManlyModuleTxt.23"),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         if(this.curHeroLv < this.curNeedLv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("manlyHeroNeedLv.3"),this.curNeedLv),
               "textFormat":TextFormatLib.greenBig_14px
            });
            return;
         }
         afterHtid = int(XmlManager.manlyHeroXML.children().(@needHeroTid == comp.advHtid).attribute("afterTransferTid"));
         if(model)
         {
            hid = int(model.hid);
         }
         this._serviceProxy.convert(hid,this.comp.advHtid,afterHtid);
      }
      
      private function modelArr() : Array
      {
         var _loc5_:int = 0;
         var _loc1_:int = int(MainData.getInstance().groupData.heroListWithoutRoleHero.length);
         var _loc2_:Array = MainData.getInstance().groupData.heroListWithoutRoleHero;
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc1_)
         {
            _loc5_ = int(HeroDataUtil.indexHeroModelID(_loc2_[_loc4_].htid));
            _loc3_.push(_loc5_);
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.MANLY_HERO_SUC];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ManlySucWindow = null;
         var _loc3_:AutoLoadSwfAnimationADT = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.MANLY_HERO_SUC:
               this.comp.close();
               _loc2_ = new ManlySucWindow();
               PopUpCenter.addPopUp(ManlySucWindow.NAME,_loc2_,true,true,this._noteBody);
               _loc3_ = new AutoLoadSwfAnimationADT();
               _loc3_.className = "heroSoulTransferSuccessAnimation";
               _loc3_.swfPath = "swfs/groupHero/hero_soul_transfer_animation.swf";
               _loc3_.stagePostion = this.comp.localToGlobal(new Point(300,380));
               sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc3_);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
      }
      
      public function get comp() : AdvancedLayerComp
      {
         return viewComponent as AdvancedLayerComp;
      }
   }
}

