package astrolabe.mediator
{
   import astrolabe.proxy.AstrolabeProxy;
   import astrolabe.utill.AstrolabeUtill;
   import astrolabe.view.AstrolabeBuyStone;
   import astrolabe.view.AstrolabeModule;
   import astrolabe.view.AstrolabeReset;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.*;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.movieclip.LoopTimeMovieClip;
   import mmo.ui.control.window.WindowModel;
   import mmo.utils.AutoLoadMovieClip;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AstrolabeMediator extends PirateMediator
   {
      
      public static const NAME:String = "AstrolabeMediator";
      
      private var resetWin:AstrolabeReset;
      
      public function AstrolabeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         (param2 as AstrolabeModule).takeExpButton.addEventListener(MouseEvent.CLICK,this.onTakeExpButton);
         (param2 as AstrolabeModule).buyButton.addEventListener(MouseEvent.CLICK,this.onBuyButton);
         (param2 as AstrolabeModule).buyButton.setToolTip(Globalization.getString("Astrolabe.button.buy"));
         (param2 as AstrolabeModule).showHander = this.showHander;
         (param2 as AstrolabeModule).mountBtn.addEventListener(MouseEvent.CLICK,this.onMount);
         (param2 as AstrolabeModule).demountBtn.addEventListener(MouseEvent.CLICK,this.onDemount);
         (param2 as AstrolabeModule).resetBtn.addEventListener(MouseEvent.CLICK,this.onRest);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().astrolabeData,MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests().concat([NoticeConst.SC_ASTROLABE_CHANAGE_TRAY,NoticeConst.SC_ASTROLABE_MOUNT,NoticeConst.SC_ASTROLABE_DEMOUNT,NoticeConst.SC_ASTROLABE_UPGRADE_MAIN,NoticeConst.SC_ASTROLABE_BUY,NoticeConst.SC_ASTROLABE_INIT,NoticeConst.SC_ASTROLABE_TAKE,NoticeConst.SC_ASTROLABE_UPGRADE_DOWER]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:LoopTimeMovieClip = null;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case NoticeConst.SC_ASTROLABE_CHANAGE_TRAY:
               this.showMount(param1.getBody().currentId);
               this.showReset(param1.getBody().currentId);
               this.refreshMount();
               break;
            case NoticeConst.SC_ASTROLABE_MOUNT:
               this.showMount(param1.getBody() as int);
               this.refreshMount();
               break;
            case NoticeConst.SC_ASTROLABE_DEMOUNT:
               this.showMount(param1.getBody() as int);
               this.refreshMount();
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_MAIN:
               this.refreshLabels();
               this.playUpgradeMc();
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_DOWER:
               this.refreshLabels();
               if(param1.getBody().showUpdate)
               {
                  this.playUpgradeMc();
               }
               break;
            case NoticeConst.SC_ASTROLABE_BUY:
               this.refreshLabels();
               break;
            case NoticeConst.SC_ASTROLABE_INIT:
               this.refreshLabels();
               this.refreshMount();
               break;
            case NoticeConst.SC_ASTROLABE_TAKE:
               this.refreshLabels();
               _loc2_ = new LoopTimeMovieClip(AssetManager.getMc("AstrolabeTake"));
               _loc2_.x = 263;
               _loc2_.y = 270;
               (viewComponent as AstrolabeModule).addChild(_loc2_);
         }
      }
      
      private function showMount(param1:int) : void
      {
         var _loc2_:Boolean = param1 == AstrolabeConst.MAIN_ID;
         if(_loc2_)
         {
            (viewComponent as AstrolabeModule).mountBtn.visible = (viewComponent as AstrolabeModule).demountBtn.visible = false;
            return;
         }
         var _loc3_:Boolean = MainData.getInstance().astrolabeData.currentViewTrayId == MainData.getInstance().astrolabeData.currentTrayId;
         (viewComponent as AstrolabeModule).mountBtn.visible = !_loc3_;
         (viewComponent as AstrolabeModule).demountBtn.visible = _loc3_;
      }
      
      private function showReset(param1:int) : void
      {
         var _loc2_:Boolean = param1 == AstrolabeConst.MAIN_ID;
         (viewComponent as AstrolabeModule).resetBtn.visible = !_loc2_;
      }
      
      private function showHander(param1:* = null) : void
      {
         checkDataAvialable(this.start);
      }
      
      private function onXmlComplete() : void
      {
         var _loc1_:* = XmlManager.starexp;
         this.start();
      }
      
      private function start() : void
      {
         sendNotification(NoticeConst.CS_ASTROLABE_INIT);
      }
      
      private function refreshLabels() : void
      {
         (viewComponent as AstrolabeModule).toneNumUic.content = MainData.getInstance().astrolabeData.stone.toString();
         var _loc1_:Object = AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel);
         (viewComponent as AstrolabeModule).jieUic.text = _loc1_.step;
         (viewComponent as AstrolabeModule).levelUic.text = _loc1_.lv;
         var _loc2_:Boolean = MainData.getInstance().astrolabeData.mainLevel != MainData.getInstance().astrolabeData.mainMaxLevel;
         var _loc3_:int = AstrolabeUtill.takeValue(MainData.getInstance().astrolabeData.mainLevel);
         var _loc4_:int = _loc3_;
         if(_loc2_)
         {
            _loc4_ = AstrolabeUtill.takeValue(MainData.getInstance().astrolabeData.mainLevel + 1);
         }
         if(MainData.getInstance().astrolabeData.couldTake)
         {
            if(_loc2_)
            {
               (viewComponent as AstrolabeModule).takeExpButton.setToolTip(StringUtil.substitute(Globalization.getString("Astrolabe.button.take1"),_loc3_,_loc4_));
            }
            else
            {
               (viewComponent as AstrolabeModule).takeExpButton.setToolTip(StringUtil.substitute(Globalization.getString("Astrolabe.button.take1b"),_loc3_));
            }
            (viewComponent as AstrolabeModule).takeExpButtonBg.visible = true;
            (viewComponent as AstrolabeModule).takeExpButton.filters = [];
         }
         else
         {
            (viewComponent as AstrolabeModule).takeExpButton.setToolTip(Globalization.getString("Astrolabe.button.take2"));
            (viewComponent as AstrolabeModule).takeExpButtonBg.visible = false;
            (viewComponent as AstrolabeModule).takeExpButton.filters = [FilterLib.enbaleFilter];
         }
      }
      
      private function refreshMount() : void
      {
         var name:String = null;
         var mountFlag:Boolean = MainData.getInstance().astrolabeData.currentTrayId != 0;
         if(mountFlag)
         {
            name = XmlManager.trayDower.elements().(@giftastID == MainData.getInstance().astrolabeData.currentTrayId)[0].@name;
         }
         (viewComponent as AstrolabeModule).mountLabel.text = mountFlag ? StringUtil.substitute(Globalization.getString("Astrolabe.button.currentmount"),name) : Globalization.getString("Astrolabe.button.currentdemount");
      }
      
      protected function onDemount(param1:MouseEvent) : void
      {
         this.facade.sendNotification(NoticeConst.CS_ASTROLABE_DEMOUNT);
      }
      
      protected function onMount(param1:MouseEvent) : void
      {
         this.facade.sendNotification(NoticeConst.CS_ASTROLABE_MOUNT);
      }
      
      protected function onConstellationInfoButton(param1:MouseEvent) : void
      {
      }
      
      protected function onMainAstrolabeInfoButton(param1:MouseEvent) : void
      {
      }
      
      protected function onBuyButton(param1:MouseEvent) : void
      {
         var _loc2_:int = 3;
         if(MainData.getInstance().userData.vip >= int(XmlManager.starstone.starstone.@needVip))
         {
            _loc2_ = 4;
         }
         var _loc3_:WindowModel = new AstrolabeBuyStone(_loc2_);
         PopUpCenter.addPopUp(AstrolabeBuyStone.NAME,_loc3_,true,true);
      }
      
      protected function onTakeExpButton(param1:MouseEvent) : void
      {
         if(!MainData.getInstance().astrolabeData.couldTake)
         {
            return;
         }
         this.facade.sendNotification(NoticeConst.CS_ASTROLABE_TAKE);
      }
      
      private function playUpgradeMc() : void
      {
         var _loc1_:AutoLoadMovieClip = new AutoLoadMovieClip();
         _loc1_.setData("UpLevelMC","swfs/formation/lvUp.swf");
         sendNotification(NoticeConst.SHOWTIPS_MC,{
            "mc":_loc1_,
            "isClear":true,
            "point":new Point(520,100)
         });
      }
      
      protected function onRest(param1:MouseEvent) : void
      {
         var _loc5_:AstrolabeNode = null;
         var _loc6_:Point = null;
         var _loc2_:int = (facade.retrieveProxy(AstrolabeProxy.NAME) as AstrolabeProxy).currentTrayId;
         var _loc3_:Vector.<AstrolabeNode> = MainData.getInstance().astrolabeData.trays[_loc2_];
         var _loc4_:int = 0;
         for each(_loc5_ in _loc3_)
         {
            _loc4_ += _loc5_.level;
         }
         if(_loc4_ == 0)
         {
            _loc6_ = new Point((Core.stgW >> 1) - 82,(Core.stgH >> 1) - 15);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Astrolabe.label.cantReset"),
               "point":_loc6_
            });
            return;
         }
         this.resetWin = new AstrolabeReset();
         PopUpCenter.addPopUp(AstrolabeReset.NAME,this.resetWin,true,true);
      }
   }
}

