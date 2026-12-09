package hire.command
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.proxy.HireHeroProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HireHeroCommand extends SimpleCommand
   {
      
      public function HireHeroCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:String = null;
         var _loc2_:HireHeroProxy = AppFacade.instance.retrieveProxy(HireHeroProxy.NAME) as HireHeroProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PEAKEDNESS_HIRE_BUYNEWSLOT:
               _loc4_ = int(_loc3_.slot);
               _loc2_.buyNewSlot(_loc4_,_loc3_.gold);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO:
               _loc5_ = int(_loc3_.index);
               _loc6_ = Boolean(_loc3_.refresh);
               _loc2_.getGuildHeroInfo(_loc5_,_loc6_);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_GETHERODETAILINFO:
               _loc7_ = int(_loc3_);
               _loc2_.getHeroDetailInfo(_loc7_);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_GETHEROREWARD:
               _loc2_.getHeroReward(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_GETUSERUPLOADINFO:
               _loc2_.getUserUploadInfo(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_RENTHERO:
               _loc8_ = int(_loc3_.hid);
               _loc9_ = int(_loc3_.pageNum);
               _loc10_ = int(_loc3_.type);
               _loc11_ = int(_loc3_.num);
               _loc2_.rentHero(_loc8_,_loc9_,_loc10_,_loc11_);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_REPLACEHERO:
               _loc12_ = int(_loc3_.hid);
               _loc13_ = int(_loc3_.slot);
               _loc14_ = int(_loc3_.costType);
               _loc15_ = int(_loc3_.costNum);
               _loc2_.replaceHero(_loc12_,_loc13_,_loc14_,_loc15_);
               break;
            case NoticeConst.CS_PEEKNESS_RESETHERO:
               _loc16_ = int(_loc3_.slot);
               _loc17_ = int(_loc3_.goldCost);
               _loc2_.resetHireHero(_loc16_,_loc17_);
               break;
            case NoticeConst.CS_PEAKEDNESS_HIRE_SETMESSAGE:
               _loc18_ = int(_loc3_.slot);
               _loc19_ = _loc3_.msg;
               _loc2_.setMessage(_loc18_,_loc19_);
         }
      }
   }
}

