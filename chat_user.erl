-module(chat_user).
-behavior(gen_server).

-export([start_link/0, add_message/3, get_messages/1]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {
    messages = [] :: [{binary(), binary()}]    
}).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

add_message(UserPid, UserName, Msg) ->
    gen_server:cast(UserPid, {add_message, UserName, Msg}), ok.

get_messages(UserPid) ->
    gen_server:call(UserPid, get_messages).

init([]) ->
    {ok, #state{}}.

handle_call(get_messages, _From, #state{messages = Messages} = State) ->
    Reply = lists:reverse(Messages),
    {reply, Reply, State}.

handle_cast({add_message, UserName, Msg}, #state{messages = Messages} = State) ->
    NewMsgs = [{UserName, Msg} | Messages],
    NewState = State#state{messages = NewMsgs},
    {noreply, NewState}.

handle_info(_Any, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVersion, State, _Extra) ->
    {ok, State}.