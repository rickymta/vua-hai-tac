package ChallengeGuild.mediator
{
   import ChallengeGuild.view.ChallengeGuildArmsItem;
   import ChallengeGuild.view.MyChangeGuildArms;
   import game.data.PirateMediator;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ChallengeGuildSupportMediator extends PirateMediator
   {
      
      public static const NAME:String = "ChallengeGuildSupportMediator";
      
      public function ChallengeGuildSupportMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:ChallengeGuildArmsItem = null;
         var _loc2_:Array = [];
         while(this.getView().sp.numChildren > 0)
         {
            this.getView().sp.removeChildAt(0);
         }
         for(_loc3_ in param1)
         {
            _loc2_.push(_loc3_);
         }
         _loc2_.sort(Array.DESCENDING);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc5_ = param1[_loc2_[_loc4_]];
            _loc6_ = new ChallengeGuildArmsItem();
            _loc6_.x = -5;
            _loc6_.y = 10 + _loc6_.height * _loc4_;
            _loc6_.setData(_loc5_,_loc2_[_loc4_]);
            this.getView().sp.addChild(_loc6_);
            _loc4_++;
         }
         this.getView().text.text = StringUtil.substitute(Globalization.getString("matchRule.11"),_loc2_.length);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         switch(0)
         {
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
      
      public function getView() : MyChangeGuildArms
      {
         return this.viewComponent as MyChangeGuildArms;
      }
   }
}

