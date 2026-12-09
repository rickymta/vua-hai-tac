package partner.mvc.proxy
{
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.group.HeroDetailData;
   import game.data.group.TrainingHeroData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class HeroTrainingProxy extends Proxy
   {
      
      public static const NAME:String = "partner.mvc.proxy.HeroTrainingProxy";
      
      public function HeroTrainingProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function changeMode(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_CHANGEMODE,this.changeTrainModel_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_CHANGEMODE,new SocketCallback(NetConst.RE_TRAIN_CHANGEMODE,[param1,param2,param3]),param1,param2,param3);
      }
      
      private function changeTrainModel_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:TrainingHeroDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_CHANGEMODE,this.changeTrainModel_Handler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
            _loc5_.updateHeroTrainMode(_loc2_,_loc3_,_loc4_,int(param1.data));
            sendNotification(NoticeConst.SC_HERO_CHANGE_TRAINMODE,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.63"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function openTrainingSlot() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_OPENTRAINSLOT,this.openTrainingSlot_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_OPENTRAINSLOT,new SocketCallback(NetConst.RE_TRAIN_OPENTRAINSLOT));
      }
      
      private function openTrainingSlot_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:TrainingHeroDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_OPENTRAINSLOT,this.openTrainingSlot_Handler);
         if(param1.data == "ok")
         {
            MainData.getInstance().trainHeroGroup.train_slots = MainData.getInstance().trainHeroGroup.train_slots + 1;
            _loc2_ = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_.getHeroOpenTrainNeedGold(MainData.getInstance().trainHeroGroup.train_slots);
            sendNotification(NoticeConst.SC_HERO_TRAININGLIST_CHANGE);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.69"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function stopTrain(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_STOPTRAIN,this.stopTraining_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_STOPTRAIN,new SocketCallback(NetConst.RE_TRAIN_STOPTRAIN,[param1]),param1);
      }
      
      private function stopTraining_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:TrainingHeroData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_STOPTRAIN,this.stopTraining_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(_loc2_);
            MainData.getInstance().trainHeroGroup.removeTrainHero(_loc3_);
            sendNotification(NoticeConst.SC_HERO_TRAININGLIST_CHANGE,"1");
         }
      }
      
      public function rapid(param1:int) : void
      {
         var _loc2_:TrainingHeroDataProxy = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
         if(!_loc2_.canRapid())
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_RapidCD_Hero))
            {
               sendNotification(NoticeConst.CS_HERO_CLEARCDBYGOLD,[param1,NoticeConst.CS_HERO_RAPID]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("trainHero.49"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            return;
         }
         if(!_loc2_.hasEnoughExperence())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.50"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc2_.getHeroLvByID(param1) >= _loc2_.getUserLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.52"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_RAPID,this.rapid_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_RAPID,new SocketCallback(NetConst.RE_TRAIN_RAPID,[param1]),param1);
      }
      
      private function rapid_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:TrainingHeroDataProxy = null;
         var _loc4_:TrainingHeroData = null;
         var _loc5_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_RAPID,this.rapid_Handler);
         if(param1.data.hasOwnProperty("lv"))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.66"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
            _loc3_.addCDTime();
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc3_.getRapidNeedExperence();
            _loc4_ = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(_loc2_);
            _loc4_.heroData.level = param1.data.lv;
            _loc4_.heroData.exp = param1.data.exp;
            _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_);
            _loc5_.level = param1.data.lv;
            _loc5_.exp = param1.data.exp;
            sendNotification(NoticeConst.SC_HERO_RAPID,_loc2_);
         }
      }
      
      public function trainLvUp(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_HERO_LVUP,this.reTrainLvUp);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_HERO_LVUP,new SocketCallback(NetConst.RE_TRAIN_HERO_LVUP,[param1]));
      }
      
      private function reTrainLvUp(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_HERO_LVUP,this.reTrainLvUp);
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            MainData.getInstance().trainHeroGroup.cd_upgrade = int(param1.data.new_cd_upgrade);
            MainData.getInstance().trainHeroGroup.cd_time = 0;
            sendNotification(NoticeConst.SC_TRAINHERO_LEVELUP);
         }
      }
      
      public function rapidTen(param1:int) : void
      {
         var _loc2_:TrainingHeroDataProxy = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
         var _loc3_:int = _loc2_.getRapidTenCanRapidNum();
         if(!_loc2_.canRapid())
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_RapidCD_Hero))
            {
               sendNotification(NoticeConst.CS_HERO_CLEARCDBYGOLD,[param1,NoticeConst.CS_HERO_RAPIDTEN]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("trainHero.49"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            return;
         }
         if(!_loc2_.hasEnoughExperence(_loc3_))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.50"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc2_.getHeroLvByID(param1) >= _loc2_.getUserLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.52"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_RAPIDTEN,this.rapidTen_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_RAPIDTEN,new SocketCallback(NetConst.RE_TRAIN_RAPIDTEN,[param1]),param1,10);
      }
      
      private function rapidTen_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:TrainingHeroDataProxy = null;
         var _loc4_:TrainingHeroData = null;
         var _loc5_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_RAPIDTEN,this.rapidTen_Handler);
         if(param1.data.hasOwnProperty("lv"))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.66"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
            _loc3_.addCDTime(param1.data.times);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc3_.getRapidNeedExperence(param1.data.times);
            _loc4_ = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(_loc2_);
            _loc4_.heroData.level = param1.data.lv;
            _loc4_.heroData.exp = param1.data.exp;
            _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_);
            _loc5_.level = param1.data.lv;
            _loc5_.exp = param1.data.exp;
            sendNotification(NoticeConst.SC_HERO_RAPID,_loc2_);
         }
      }
      
      public function rapidByGold(param1:int) : void
      {
         var _loc2_:TrainingHeroDataProxy = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
         if(!_loc2_.hasEnoughGold())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.51"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc2_.getHeroLvByID(param1) >= _loc2_.getUserLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.52"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_RAPIDBYGOLD,this.rapidByGold_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_RAPIDBYGOLD,new SocketCallback(NetConst.RE_TRAIN_RAPIDBYGOLD,[param1]),param1);
      }
      
      private function rapidByGold_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:TrainingHeroDataProxy = null;
         var _loc4_:TrainingHeroData = null;
         var _loc5_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_RAPIDBYGOLD,this.rapidByGold_Handler);
         if(param1.data.hasOwnProperty("lv"))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.66"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_.getRapidByGoldNeedGold();
            MainData.getInstance().trainHeroGroup.rapid_times = MainData.getInstance().trainHeroGroup.rapid_times + 1;
            _loc4_ = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(_loc2_);
            _loc4_.heroData.level = param1.data.lv;
            _loc4_.heroData.exp = param1.data.exp;
            _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_);
            _loc5_.level = param1.data.lv;
            _loc5_.exp = param1.data.exp;
            sendNotification(NoticeConst.SC_HERO_RAPID,_loc2_);
         }
      }
   }
}

