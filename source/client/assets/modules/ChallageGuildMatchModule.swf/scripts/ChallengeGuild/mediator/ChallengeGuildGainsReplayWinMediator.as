package ChallengeGuild.mediator
{
   import ChallengeGuild.view.ChallengeGuildGainsReplayWin;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChallengeGuildGainsReplayWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "ChallengeGuildGainsReplayWinMediator";
      
      private var arr:Array;
      
      private var personArr:Array;
      
      public function ChallengeGuildGainsReplayWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:* = undefined;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         this.arr = [];
         var _loc2_:Boolean = false;
         this.personArr = [];
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETRECORD,{
            "replay":param1.va_guild_info.replays[0],
            "type":1
         });
         this.getView().setTab(param1.va_guild_info.replays,param1);
         for(_loc5_ in param1.va_guild_info.max_winers)
         {
            _loc7_ = MainData.getInstance().userData.all_servers;
            _loc8_ = int(MainData.getInstance().guildData.guild_id);
            for(_loc9_ in param1.va_guild_info.max_winers[_loc5_])
            {
               _loc10_ = int(String(_loc9_).replace(_loc8_,""));
               if(_loc7_.indexOf(_loc10_) != -1)
               {
                  this.arr.push(param1.va_guild_info.max_winers[_loc5_][_loc9_]);
               }
            }
         }
         _loc6_ = 0;
         while(_loc6_ < this.arr.length)
         {
            for(param1 in this.arr[_loc6_])
            {
               _loc2_ = false;
               if(this.personArr.length == 0)
               {
                  this.personArr.push({
                     "name":param1,
                     "num":this.arr[_loc6_][param1]
                  });
               }
               else
               {
                  _loc11_ = 0;
                  while(_loc11_ < this.personArr.length)
                  {
                     if(param1 == this.personArr[_loc11_].name)
                     {
                        this.personArr[_loc11_].num += this.arr[_loc6_][param1];
                        _loc2_ = true;
                        break;
                     }
                     _loc11_++;
                  }
                  if(!_loc2_)
                  {
                     this.personArr.push({
                        "name":param1,
                        "num":this.arr[_loc6_][param1]
                     });
                  }
               }
            }
            _loc6_++;
         }
         this.personArr.sortOn("num",Array.DESCENDING);
         this.getView().setRankData(this.personArr);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILDSERVICEWAR_GETRECORD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILDSERVICEWAR_GETRECORD:
               _loc2_ = [];
               _loc3_ = param1.getBody();
               _loc4_ = 0;
               while(_loc4_ < _loc3_.arena.length)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.arena[_loc4_].length)
                  {
                     _loc2_.push(_loc3_.arena[_loc4_][_loc5_]);
                     _loc5_++;
                  }
                  _loc4_++;
               }
               this.getView().setData(_loc2_,_loc3_);
         }
      }
      
      public function getView() : ChallengeGuildGainsReplayWin
      {
         return this.viewComponent as ChallengeGuildGainsReplayWin;
      }
   }
}

