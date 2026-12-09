package crossTeamModule.crosslook.mvc.model
{
   import game.manager.XmlManager;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.openModule;
   
   public class CrossLookProxy extends Proxy
   {
      
      public static const NAME:String = "CrossLookProxy";
      
      public function CrossLookProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getLookTeamInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETLOOK_TEAMINFO,this.reGetLookTeamInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETLOOK_TEAMINFO,new SocketCallback(NetConst.RE_GETLOOK_TEAMINFO));
      }
      
      private function reGetLookTeamInfo(param1:SocketDataEvent) : void
      {
         var players:Array = null;
         var heros:Object = null;
         var userHtidArr:Array = null;
         var userNameArr:Array = null;
         var j:* = undefined;
         var t:* = undefined;
         var player:Object = null;
         var a:int = 0;
         var treasureArr:Array = null;
         var m:* = undefined;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETLOOK_TEAMINFO,this.reGetLookTeamInfo);
         if(e.data != "err")
         {
            if(e.data != null)
            {
               players = [];
               heros = e.data.heros;
               userHtidArr = [];
               userNameArr = [];
               for(j in e.data.team_members)
               {
                  userHtidArr.push(e.data.team_members[j].hid);
                  userNameArr.push(e.data.team_members[j].uname);
               }
               for(t in heros)
               {
                  player = {};
                  player.id = heros[t].htid;
                  player.modelid = heros[t].htid;
                  player.level = heros[t].level;
                  a = userHtidArr.indexOf(heros[t].hid);
                  if(a != -1)
                  {
                     player.name = userNameArr[a];
                  }
                  else
                  {
                     player.name = String(XmlManager.heroTemplete.children().(@htid == heros[t].htid).attribute("name"));
                  }
                  player.currentHP = heros[t].currHp;
                  player.maxHP = heros[t].maxHp;
                  player.attackSkill = heros[t].attackSkill;
                  player.rageSkill = heros[t].rageSkill;
                  treasureArr = [];
                  for(m in heros[t].jewelry)
                  {
                     treasureArr.push(heros[t].jewelry[m]);
                  }
                  player.treasures = treasureArr;
                  player.daimonApple = heros[t].daimonApple;
                  player.equipInfo = heros[t].equipInfo;
                  players.push(player);
               }
               openModule(ModuleName.module_battle_hero_info,true,players);
            }
         }
      }
   }
}

