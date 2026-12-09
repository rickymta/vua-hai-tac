package allBlue.mediator
{
   import allBlue.command.AllblueLevelUpCommand;
   import allBlue.dataManager.AllBlueManager;
   import allBlue.proxy.AllblueLevelUpProxy;
   import allBlue.util.AllBlueUtil;
   import allBlue.view.levelUp.AllblueLevelUpWindow;
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class AllblueLevelUpMediator extends PirateMediator
   {
      
      public static const NAME:String = "allBlue.mediator.AllblueLevelUpMediator";
      
      private var _win:AllblueLevelUpWindow;
      
      private var _tweenIndexKey:uint;
      
      public var _tweenArray:Object = {};
      
      public function AllblueLevelUpMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._win = param1 as AllblueLevelUpWindow;
         this._win.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_GET_ALLBLUE_LEVELINFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData];
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new AllblueLevelUpProxy());
         facade.registerCommand(NoticeConst.CS_GET_ALLBLUE_LEVELINFO,AllblueLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_ALLBLUE_DONATE_GOLD,AllblueLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_ALLBLUE_DONATE_ITEM,AllblueLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_ALLBLUE_FISHING_GAME,AllblueLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_ALLBLUE_DONATE_ITEM_BUY,AllblueLevelUpCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(AllblueLevelUpProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_ALLBLUE_LEVELINFO);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_DONATE_GOLD);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_DONATE_ITEM);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_FISHING_GAME);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_DONATE_ITEM_BUY);
      }
      
      private function updateLevelUpData() : void
      {
         var _loc1_:AllblueLevelUpProxy = facade.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         this._win.curLevelLabel.text = StringUtil.substitute(Globalization.getString("AllBlue.27"),_loc1_.curLevel);
         this._win.curPointLabel.text = _loc1_.curPoint.toString();
         var _loc2_:int = AllBlueManager.instance.getUpgradeNeedPoint(_loc1_.curLevel);
         if(_loc2_ == 0)
         {
            this._win.needLevelLabel.text = Globalization.getString("AllBlue.47");
         }
         else
         {
            this._win.needLevelLabel.text = _loc2_.toString();
         }
         var _loc3_:Array = AllBlueManager.instance.getNormalCollectNumById(_loc1_.curLevel);
         this._win.collectLabel.text = StringUtil.substitute(Globalization.getString("AllBlue.51"),_loc3_[0],_loc3_[1]);
         var _loc4_:Array = AllBlueManager.instance.getLittleGoldCollectNumById(_loc1_.curLevel);
         var _loc5_:String = _loc4_.length == 1 ? _loc4_[0] : _loc4_[0] + "~" + _loc4_[1];
         var _loc6_:Array = AllBlueManager.instance.getMoreGoldCollectNumById(_loc1_.curLevel);
         var _loc7_:String = _loc6_.length == 1 ? _loc6_[0] : _loc6_[0] + "~" + _loc6_[1];
         if(Boolean(_loc4_) && Boolean(_loc6_))
         {
            this._win.goldLabel.text = StringUtil.substitute(Globalization.getString("AllBlue.82"),_loc5_,_loc7_);
         }
         else
         {
            this._win.goldLabel.text = "0";
         }
         sendNotification(AllBlueUtil.UPDATE_ALLBLUE_UPGRADE,{
            "level":_loc1_.curLevel,
            "point":_loc1_.curPoint
         });
      }
      
      private function generateLevelUpEffect() : void
      {
         var effect:MovieClip = null;
         var totalNum:int = 4;
         var animationTime:Number = 1;
         var i:int = 0;
         while(i < totalNum - 1)
         {
            ++this._tweenIndexKey;
            this.generateOneAnimation(animationTime);
            animationTime += 0.1;
            i++;
         }
         effect = AssetManager.getMc("AllBlueLevelUp");
         if(effect)
         {
            Core.topView.addChild(effect);
            effect.x = Core.stgW - effect.width >> 1;
            effect.y = Core.stgH - effect.height >> 1;
            effect.x += 40;
            effect.y -= 40;
            effect.gotoAndPlay(1);
            effect.addFrameScript(effect.totalFrames - 1,function():void
            {
               effect.parent && effect.parent.removeChild(effect);
               effect.gotoAndStop(1);
               effect = null;
            });
         }
      }
      
      private function generateOneAnimation(param1:Number = 1) : void
      {
         var lastTime:Number;
         var ui:UISkin;
         var t:uint = 0;
         var baseTime:Number = param1;
         ++this._tweenIndexKey;
         t = this._tweenIndexKey;
         lastTime = 1;
         lastTime = baseTime + Math.random() * 0.2;
         ui = UIManager.getUISkin("grainBlue");
         ui.x = Core.stg.mouseX;
         ui.y = Core.stg.mouseY;
         Core.mainView.addChild(ui);
         this._tweenArray[this._tweenIndexKey] = TweenMax.to(ui,lastTime,{
            "x":170,
            "y":6,
            "onComplete":function():void
            {
               var _loc1_:* = _tweenArray[t];
               if(_loc1_)
               {
                  if(_loc1_.target)
                  {
                     DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                  }
                  _loc1_.kill();
               }
               delete _tweenArray[t];
            }
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:AllblueLevelUpProxy = facade.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_ALLBLUE_LEVELINFO:
               this.updateLevelUpData();
               break;
            case NoticeConst.SC_ALLBLUE_DONATE_GOLD:
            case NoticeConst.SC_ALLBLUE_DONATE_ITEM:
               this.updateLevelUpData();
               if(Boolean(_loc3_))
               {
                  this.generateLevelUpEffect();
               }
               break;
            case NoticeConst.SC_ALLBLUE_FISHING_GAME:
               this._win.fingerGuessWin.playEffect(_loc3_.type,_loc3_.getPoint,_loc3_.result);
               this._win.fingerGuessWin.updateData(_loc2_.surplusFishingNum);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_ALLBLUE_LEVELINFO,NoticeConst.SC_ALLBLUE_DONATE_GOLD,NoticeConst.SC_ALLBLUE_DONATE_ITEM,NoticeConst.SC_ALLBLUE_FISHING_GAME];
      }
   }
}

