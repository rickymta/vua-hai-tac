package astrolabe.mediator
{
   import astrolabe.config.AstrolabeConfig;
   import astrolabe.events.AstrolabeEvent;
   import astrolabe.utill.AstrolabeUtill;
   import astrolabe.view.AstrolabeBuyStone;
   import astrolabe.view.AstrolabePlateContent;
   import astrolabe.view.BigMianStar;
   import astrolabe.view.DowerStar;
   import astrolabe.view.MianStar;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.user.AstrolabeConst;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.WindowModel;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AstrolabePlateContentMediator extends PirateMediator
   {
      
      public static const NAME:String = "AstrolabePlateContentMediator";
      
      private var currentTrayID:int;
      
      public function AstrolabePlateContentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this.getView().bigMianStar.addEventListener(AstrolabeEvent.LEVEUP_MIANSTAR,this.leveup_basicstar);
      }
      
      protected function leveup_dowerstar(param1:AstrolabeEvent) : void
      {
         var _loc3_:Point = null;
         var _loc4_:int = 0;
         var _loc5_:WindowModel = null;
         var _loc2_:int = AstrolabeUtill.stoneIsEnough(param1.para.starId);
         if(_loc2_ == AstrolabeConst.LEVELUP_OK)
         {
            sendNotification(NoticeConst.CS_ASTROLABE_UPGRADE_DOWER,{
               "trayID":this.currentTrayID,
               "starID":param1.para.starId
            });
         }
         else
         {
            if(_loc2_ == AstrolabeConst.LEVELUP_STONE_ERROR)
            {
               _loc4_ = 3;
               if(MainData.getInstance().userData.vip >= int(XmlManager.starstone.starstone.@needVip))
               {
                  _loc4_ = 4;
               }
               _loc5_ = new AstrolabeBuyStone(_loc4_);
               PopUpCenter.addPopUp(AstrolabeBuyStone.NAME,_loc5_,true,true);
            }
            _loc3_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AstrolabeUpgradeStar." + _loc2_),
               "point":_loc3_
            });
         }
      }
      
      protected function leveup_basicstar(param1:AstrolabeEvent) : void
      {
         var _loc3_:Point = null;
         var _loc4_:int = 0;
         var _loc5_:WindowModel = null;
         var _loc2_:int = AstrolabeUtill.stoneIsEnough(this.getView().bigMianStar.nextLvID);
         if(_loc2_ == AstrolabeConst.LEVELUP_OK)
         {
            sendNotification(NoticeConst.CS_ASTROLABE_UPGRADE_MAIN);
         }
         else
         {
            if(_loc2_ == AstrolabeConst.LEVELUP_STONE_ERROR)
            {
               _loc4_ = 3;
               if(MainData.getInstance().userData.vip >= int(XmlManager.starstone.starstone.@needVip))
               {
                  _loc4_ = 4;
               }
               _loc5_ = new AstrolabeBuyStone(_loc4_);
               PopUpCenter.addPopUp(AstrolabeBuyStone.NAME,_loc5_,true,true);
            }
            _loc3_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AstrolabeUpgradeStar." + _loc2_),
               "point":_loc3_
            });
         }
      }
      
      override protected function dataSource() : Array
      {
         return super.dataSource();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case NoticeConst.SC_ASTROLABE_CHANAGE_TRAY:
               this.showTray(param1.getBody());
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_MAIN:
               this.upgrade_main(param1.getBody());
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_DOWER:
               this.upgrade_dower(param1.getBody());
         }
      }
      
      private function upgrade_main(param1:Object) : void
      {
         var _loc4_:MianStar = null;
         var _loc2_:BigMianStar = this.getView().bigMianStar;
         var _loc3_:Dictionary = this.getView().mianStars;
         if(MainData.getInstance().astrolabeData.mainLevel % AstrolabePlateContent.STEPSIZE == 0)
         {
            this.playStepUpMC();
         }
         else
         {
            _loc2_.setLv(MainData.getInstance().astrolabeData.mainLevel);
            _loc4_ = _loc3_[_loc2_.basicLv - 1];
            _loc4_.upDataState(_loc2_.basicLv);
            _loc4_.playMC();
         }
      }
      
      private function playStepUpMC() : void
      {
         var content:AstrolabePlateContent = null;
         var stepUpMC:MovieClip = null;
         content = this.getView();
         stepUpMC = AssetManager.getMc("AstrolabeUpgradeMainStep");
         this.getView().addChild(stepUpMC);
         stepUpMC.x = 255;
         stepUpMC.y = 245;
         stepUpMC.addFrameScript(stepUpMC.totalFrames - 1,function():void
         {
            stepUpMC.stop();
            content.bigMianStar.setLv(MainData.getInstance().astrolabeData.mainLevel);
            stepUpMC.parent && stepUpMC.parent.removeChild(stepUpMC);
            showMianStars({"currentId":1});
         });
      }
      
      private function upgrade_dower(param1:Object) : void
      {
         var _loc3_:DowerStar = null;
         var _loc2_:Dictionary = this.getView().dowerStars;
         for each(_loc3_ in _loc2_)
         {
            _loc3_.updataState();
            if(int(param1.currentStartId) == _loc3_.star.id)
            {
               _loc3_.roll_over(null);
            }
         }
      }
      
      private function setBigMianStarVisible(param1:Boolean) : void
      {
         this.getView().bigMianStar.visible = param1;
      }
      
      private function showTray(param1:Object) : void
      {
         switch(param1.currentId)
         {
            case AstrolabeConfig.MAIN_TRAY_ID:
               this.showMianStars(param1);
               break;
            default:
               this.showDowerStars(param1);
         }
      }
      
      private function clearStars() : void
      {
         var _loc2_:DowerStar = null;
         var _loc3_:* = undefined;
         var _loc4_:Dictionary = null;
         var _loc5_:MianStar = null;
         var _loc1_:Dictionary = this.getView().dowerStars;
         for(_loc3_ in _loc1_)
         {
            _loc2_ = _loc1_[_loc3_];
            _loc2_.removeEventListener(AstrolabeEvent.LEVEUP_DOWERSTAR,this.leveup_dowerstar);
            _loc2_.removeEventListener(MouseEvent.ROLL_OUT,this.mianStarROLL_OUT);
            _loc2_.removeEventListener(MouseEvent.ROLL_OVER,this.mianStarROLL_OVER);
            _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
            delete _loc1_[_loc3_];
         }
         _loc4_ = this.getView().mianStars;
         for(_loc3_ in _loc4_)
         {
            _loc5_ = _loc4_[_loc3_];
            _loc5_.removeEventListener(MouseEvent.ROLL_OUT,this.mianStarROLL_OUT);
            _loc5_.removeEventListener(MouseEvent.ROLL_OVER,this.mianStarROLL_OVER);
            _loc5_.clear();
            _loc5_.parent && _loc5_.parent.removeChild(_loc5_);
            delete _loc4_[_loc3_];
         }
      }
      
      private function showDowerStars(param1:Object) : void
      {
         var dowerStars:Dictionary = null;
         var dowerStar:DowerStar = null;
         var dowerXML:XML = null;
         var starsIDArray:Array = null;
         var pointsString:Array = null;
         var points:Array = null;
         var j:int = 0;
         var i:int = 0;
         var data:Object = param1;
         this.clearStars();
         this.currentTrayID = data.currentId;
         dowerStars = this.getView().dowerStars;
         this.getView().bigMianStar.visible = false;
         dowerXML = XmlManager.trayDower.elements().(@giftastID == data.currentId)[0];
         starsIDArray = String(dowerXML.@giftGroupID).split(",");
         pointsString = String(dowerXML.@giftCoord).split(",");
         points = new Array();
         j = 0;
         while(j < pointsString.length)
         {
            points.push(new Point(String(pointsString[j]).split("|")[0],String(pointsString[j]).split("|")[1]));
            j++;
         }
         i = 0;
         while(i < starsIDArray.length)
         {
            dowerStar = new DowerStar();
            dowerStar.setData({
               "node":MainData.getInstance().astrolabeData.starts[starsIDArray[i]],
               "coord":points[i]
            });
            dowerStar.updataState();
            this.getView().addChild(dowerStar);
            dowerStars[starsIDArray[i]] = dowerStar;
            dowerStar.addEventListener(AstrolabeEvent.LEVEUP_DOWERSTAR,this.leveup_dowerstar);
            i++;
         }
      }
      
      private function showMianStars(param1:Object) : void
      {
         var mianStars:Dictionary = null;
         var mianStar:MianStar = null;
         var mainTrayXML:XML = null;
         var starsIDArray:Array = null;
         var i:int = 0;
         var data:Object = param1;
         this.clearStars();
         this.currentTrayID = data.currentId;
         mianStars = this.getView().mianStars;
         this.getView().bigMianStar.visible = true;
         this.getView().bigMianStar.setLv(MainData.getInstance().astrolabeData.mainLevel);
         mainTrayXML = XmlManager.trayMain.elements().(@mainStage == this.getView().bigMianStar.basicStep)[0];
         starsIDArray = String(mainTrayXML.@mainIDGroup).split(",");
         i = 0;
         while(i < AstrolabeConfig.getInstance().trayMainCoords.length)
         {
            mianStar = new MianStar();
            mianStar.setData({
               "id":starsIDArray[i],
               "index":i,
               "coord":AstrolabeConfig.getInstance().trayMainCoords[i]
            });
            mianStar.upDataState(this.getView().bigMianStar.basicLv);
            this.getView().addChild(mianStar);
            mianStars[i] = mianStar;
            if(starsIDArray.length == i + 1)
            {
               break;
            }
            i++;
         }
      }
      
      private function mianStarROLL_OVER(param1:MouseEvent) : void
      {
      }
      
      private function mianStarROLL_OUT(param1:MouseEvent) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ASTROLABE_CHANAGE_TRAY,NoticeConst.SC_ASTROLABE_UPGRADE_MAIN,NoticeConst.SC_ASTROLABE_UPGRADE_DOWER];
      }
      
      public function getView() : AstrolabePlateContent
      {
         return this.getViewComponent() as AstrolabePlateContent;
      }
   }
}

